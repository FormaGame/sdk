"""Offline 02 producer runner, independent evidence verifier and gap report."""
import argparse
from collections import Counter, defaultdict
import json
import re
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

import feedback
import shipping
import probes
import scenarios
import integration_lock as pins
from contract import require, unique, distinct
from framework import ROOT
from integration_lock import encode, file_hash, load_pinned, validate_lock
from package import digest

CLI_ARGS={'cli/validate':['validate','packages/hello'],'cli/offline':['install','--offline'],
          'cli/frozen':['install','--frozen'],'cli/sdk-install':['sdk','install','--path']}


def identity(lock,name,gate):
    b=lock['builds'][name]
    require(b['buildId'],'Unresolved build '+name)
    require(not lock['replay06'] or gate=='06','Historical evidence only applies to 06')
    require(gate=='all' or name.split('-')[1] in probes.GATES[gate],'Unsupported milestone producer')
    return dict(build=name,gate=gate,lock=digest(encode(lock)),contract=lock['sdk']['fingerprint'],
                sdk=lock['sdk']['revision'],producer=b,peer=lock['builds'].get(b['peerBuild']))


def clean_env():
    return {k:v for k,v in os.environ.items() if k.upper() in
            {'PATH','TEMP','TMP','TMPDIR','SYSTEMROOT','WINDIR','LANG','LOCALAPPDATA','HOME'}}


def cli_run(binary,ids,assets,folder,artifacts):
    sdk=folder/'sdk'
    sdk.mkdir()
    archive='forma-sdk-1.0.0.zip'
    blob=pins.package.bounded(assets/archive,8*pins.package.MIB)
    manifest=pins.package.bounded(assets/'manifest.json',16384)
    require(digest(blob)==artifacts[archive] and digest(manifest)==artifacts['manifest.json'],
            'Changed SDK input')
    verified=pins.package.unpack(blob,pins.package.parse(manifest),replay06=artifacts==pins.PINS)
    for relative,data in verified.items():
        path=sdk/relative
        path.parent.mkdir(parents=True,exist_ok=True)
        with path.open('xb') as f:
            f.write(data)
    project=folder/'project'
    shutil.copytree(sdk/'examples/first-project',project)
    env=dict(clean_env(),FORMA_DATA_DIR=str(folder/'data'),HOME=str(folder),LOCALAPPDATA=str(folder))
    rows=[]
    for key in ids:
        args=CLI_ARGS[key]+([str(sdk)] if key=='cli/sdk-install' else [])
        process=subprocess.run([binary,*args],env=env,cwd=project,capture_output=True,timeout=90)
        rows.append(dict(id=key,actual=dict(exitCode=process.returncode),
                         evidence=dict(command=CLI_ARGS[key],stdout=digest(process.stdout),
                                       stderr=digest(process.stderr),exitCode=process.returncode)))
    return rows


def execute(lock,name,gate,assets,binary,runner,peer,records=None,records_sha=None,receipt=None):
    validate_lock(lock)
    pins.validate_assets(assets,lock['replay06'])
    meta=identity(lock,name,gate)
    require(sys.platform=='darwin' and meta['producer']['platform']=='Mac' or
            sys.platform=='win32' and meta['producer']['platform']=='Win64','Wrong runner platform')
    b=meta['producer']
    adapter=b['adapter']
    if b['receiptSha256']:
        require(receipt and file_hash(receipt)==b['receiptSha256'],'Missing or stale producer receipt')
    if records or records_sha:
        require(records and records_sha and adapter=='shipping' and gate=='06','Records only for Shipping 06')
    if lock['replay06'] and adapter=='shipping':
        require(records,'Supply reviewed devsession records')
    ids=probes.selected(adapter,gate)
    require(ids,'No mandatory probes in selected suite')
    require(file_hash(binary)==b['binarySha256'],'Stale binary')
    with tempfile.TemporaryDirectory() as tmp:
        folder=Path(tmp)
        if adapter=='cli':
            rows=cli_run(binary.resolve(),ids,assets,folder,lock['sdk']['artifacts'])
        else:
            require(runner and file_hash(runner)==b['runnerSha256'],'Untrusted adapter')
            args=[runner.resolve(),binary.resolve()]
            if adapter=='network':
                require(peer and file_hash(peer)==meta['peer']['binarySha256'],'Wrong peer binary')
                args.append(peer.resolve())
            if adapter=='shipping':
                require(runner.resolve()!=binary.resolve(),'External smoke adapter required')
            if lock['replay06'] and adapter=='native':
                require(runner.name.lower()=='gate06.cmd','Expected gate06.cmd')
            if runner.suffix.lower()=='.cmd':
                require(sys.version_info>=(3,11) and adapter=='native' and gate=='06','Use Python 3.11+ with gate06.cmd')
                args=[sys.executable,'-I','-B','-x',*args]
            if records:
                require(sys.version_info>=(3,11),'Use Python 3.11+ with devsession.py')
                rows=shipping.read(records,records_sha,ids,binary,b)
            else:
                rows=shipping.dispatch(args,meta,ids,probes.catalog(),probes.PHASES,folder,clean_env())
    require(file_hash(binary)==b['binarySha256'],'Changed binary')
    if adapter!='cli':
        require(file_hash(runner)==b['runnerSha256'],'Changed runner')
    if adapter=='network':
        require(file_hash(peer)==meta['peer']['binarySha256'],'Changed network peer')
    return dict(meta=meta,observations=rows)


def observed(row,obs,meta):
    """Return assertion failures, rejecting absent or structurally incomplete proof."""
    key=row['id']
    adapter=meta['producer']['adapter']
    require(type(obs)==dict and set(obs)=={'id','actual','evidence'} and obs['id']==key,key+' fields')
    actual,evidence=obs['actual'],obs['evidence']
    require(type(evidence)==dict and evidence and type(actual)==dict and actual,key+' missing proof')
    if adapter=='cli':
        require(set(evidence)=={'command','stdout','stderr','exitCode'} and
                evidence['command']==CLI_ARGS[key] and evidence['exitCode']==actual['exitCode'] and
                all(re.fullmatch(pins.DIGEST,evidence[k]) for k in ['stdout','stderr']),key+' process')
    else:
        require(type(evidence.get('test'))==str and evidence['test'].strip() and
                type(evidence.get('trace'))==list and evidence['trace'] and
                all(type(t)==str and t.strip() and len(t)<=2048 for t in evidence['trace']),key+' missing trace')
    if adapter=='shipping':
        require(evidence.get('external') is True and evidence.get('aliveAfterDisconnect') is True,
                key+' missing external process observation')
        frames=evidence['frames']
        require(type(frames)==list and frames,key+' missing frames')
        methods=[r['frame']['method'] for r in frames]
        if meta.get('contract')==pins.ARCHIVED_FP:
            require(re.fullmatch(pins.DIGEST,evidence.get('recordSha256','')) and
                    type(evidence.get('seconds')) in (int,float) and 0<evidence['seconds']<=shipping.budget(key),
                    'Missing external recording provenance')
            shutdown=evidence.get('shutdown')
            tail=['session.stop','session.stopped'] if key in ('shipping/reload','shipping/rollback') else []
            require(type(shutdown)==list and [r['frame']['method'] for r in shutdown]==tail
                    and feedback.exchange(frames+shutdown)=='closed','Incomplete recorder shutdown')
        expected=row['stimulus']
        if key in ('shipping/reload','shipping/revocation','shipping/rollback','shipping/stop'):
            methods=[m for m in methods if m!='session.pending']
            expected=[m for m in expected if m!='session.pending']
        require(methods==expected,key+' wrong exchange')
        code={'shipping/rollback':'reload_failed','shipping/failure':'wrong_experience'}.get(key)
        if code:
            require(frames[-1]['frame']['body']['code']==code,key+' wrong failure code')
        if key=='shipping/timeout':
            require(type(evidence.get('seconds')) in (float,int) and
                    120<=evidence['seconds']<=shipping.budget(key),'Timeout duration')
        require(frames[0]['frame']['session']!='1'*32,'Static example session')
        profiles=[feedback.PROFILE] if key=='shipping/diagnostics' else []
        require(feedback.exchange(frames,profiles,profiles)==actual['state'],key+' state')
        if profiles:
            require(evidence['negotiated']==feedback.PROFILE,key+' profile')
    elif adapter!='cli':
        require(evidence['role']==row['role'] and evidence['api']==row['api'] and
                type(evidence['bound'])==bool and type(evidence['executed'])==bool,key+' binding')
        if not evidence['executed']:
            require(actual=={'blocked':'unavailable'},key+' unavailable')
            return 'blocked'
        if adapter=='network':
            for side in ('clientTrace','serverTrace'):
                require(type(evidence[side])==list and evidence[side] and
                        all(type(v)==str and v.strip() for v in evidence[side]),key+' missing peer trace')
            require(evidence['client']==meta['peer']['buildId'] and
                    evidence['server']==meta['producer']['buildId'] and
                    evidence['client']!=evidence['server'] and evidence['session'] and
                    evidence['clientTrace'] and evidence['serverTrace'],key+' missing network evidence')
        require(set(evidence['cleanup'])==set(probes.PHASES),key+' cleanup coverage')
        if not evidence['bound'] and row['expected'].get('code')!='unsupported_environment':
            return 'failed'
        if encode(evidence['cleanup'])!=encode(dict.fromkeys(probes.PHASES,0)):
            return 'failed'
        if key.startswith('target/forma.events.') and 'payloadType' in row['expected']:
            entry=probes.sources()[4][row['setup']['selector']]
            payload=evidence['delivered']
            if not probes.event_payload(entry['fields'],payload) or encode(payload)!=encode(evidence['emitted']):
                return 'failed'
        if key.startswith('standalone.'):
            try:
                scenarios.check_result(dict(expect=row['expected'],id=key,operations=row['stimulus']),actual)
            except SystemExit:
                return 'failed'
            return 'passed'
    return 'passed' if encode(actual)==encode(row['expected']) else 'failed'


def verify(lock,result):
    validate_lock(lock)
    require(type(result)==dict and set(result)=={'meta','observations'},'Result envelope')
    meta=result['meta']
    name,gate=meta['build'],meta['gate']
    require(encode(meta)==encode(identity(lock,name,gate)),'Stale or mixed run')
    rows=result['observations']
    ids=probes.selected(meta['producer']['adapter'],gate)
    require(type(rows)==list and ids,'Empty run')
    distinct([o['id'] for o in rows])
    require(set(ids)=={o['id'] for o in rows},'Missing or unexpected evidence IDs')
    if meta['producer']['adapter']=='shipping':
        require(all(type(o['evidence'].get('frames'))==list and o['evidence']['frames'] for o in rows),
                'Missing shipping frames')
        distinct([o['evidence']['frames'][0]['frame']['session'] for o in rows])
    return {o['id']:observed(probes.catalog()[o['id']],o,meta) for o in rows}


def report(lock,results):
    validate_lock(lock)
    statuses={}
    bindings={}
    for result in results:
        outcomes=verify(lock,result)
        for o in result['observations']:
            pair=result['meta']['build'],o['id']
            require(pair not in statuses,'Duplicate producer observation')
            statuses[pair]=outcomes[o['id']]
            bindings[pair]=o['evidence'].get('bound',False)
    grid=[]
    gaps=[]
    next_items=[]
    catalog=probes.catalog()
    _,definitions,_,_,_,_,_,owners=probes.sources()
    totals=Counter()
    role_totals={r:Counter() for r in probes.ROLES}
    gates={gate:Counter() for gate in probes.GATES}
    gate_platforms={gate:{p:Counter() for p in ('Mac','Win64')} for gate in probes.GATES}
    gate_roles={gate:{r:Counter() for r in probes.ROLES} for gate in probes.GATES}
    for name,b in lock['builds'].items():
        adapter=b['adapter']
        platform=b['platform']
        pending_full=[]
        groups=defaultdict(list)
        for key in probes.selected(adapter,'all'):
            row=catalog[key]
            state=statuses.get((name,key),'blocked')
            totals[state]+=1
            role_totals[row['role']][state]+=1
            groups[row['api'],row['role']].append((key,state))
            if state!='passed':
                if b['buildId'] and len(pending_full)<5:
                    pending_full.append(dict(build=name,gate='all',id=key,owner=row['owner'],action='run'))
                gaps.append(dict(build=name,id=key,role=row['role'],owner=row['owner'],state=state,
                                 reason='missing build' if not b['buildId'] else 'assertion failed' if state=='failed'
                                 else 'unavailable' if (name,key) in statuses else 'missing evidence'))
        for gate,suite in probes.GATES.items():
            if name.endswith('-editor') or (lock['replay06'] and gate!='06'):
                continue
            for key in suite.get(adapter,[]):
                state=statuses.get((name,key),'blocked')
                gates[gate][state]+=1
                gate_platforms[gate][platform][state]+=1
                gate_roles[gate][catalog[key]['role']][state]+=1
                if state!='passed':
                    next_items.append(dict(build=name,gate=gate,id=key,owner=catalog[key]['owner'],
                                           action='run' if b['buildId'] else 'supply pinned build'))
        if not any(i['build']==name for i in next_items):
            next_items.extend(pending_full)
        for api,d in definitions.items():
            for role in probes.ROLES:
                items=groups.get((api,role),[])
                counts=Counter(s for _,s in items)
                bound=any(bindings.get((name,k)) for k,_ in items)
                state=('inapplicable' if not items else 'failed' if counts['failed'] else
                       'blocked' if counts['blocked'] else 'passed')
                grid.append(dict(build=name,api=api,role=role,owner=owners[api],state=state,
                    declared=role in d['environments'],bound=bound,executed=counts['passed']+counts['failed'],
                    passed=counts['passed'],failed=counts['failed'],blocked=counts['blocked'],
                    justification='Outside paired network scope' if not items and adapter=='network' else
                        'External adapter has no API probe for this role' if not items else
                        'Role refusal only' if role not in d['environments'] else ''))
    def summarize_counts(c):
        p,f,bl=c.get('passed',0),c.get('failed',0),c.get('blocked',0)
        status='passed' if p>0 and not f and not bl else 'failed' if f else 'blocked'
        return dict(passed=p,failed=f,blocked=bl,verified=(status=='passed'),status=status)
    roles={r:summarize_counts(role_totals[r]) for r in probes.ROLES}
    milestones={}
    for gate in sorted(probes.GATES,key=int):
        policy=probes.POLICIES[gate]
        allowed_roles=policy['roles']
        blocked_roles=[r for r in probes.ROLES if r not in allowed_roles]
        summary=summarize_counts(gates[gate])
        by_platform={p:summarize_counts(gate_platforms[gate][p]) for p in ('Mac','Win64')}
        by_role={}
        for r in probes.ROLES:
            if r in allowed_roles:
                by_role[r]=summarize_counts(gate_roles[gate][r])
            else:
                by_role[r]=dict(passed=0,failed=0,blocked=roles[r]['blocked'],verified=False,
                                status='blocked',reason='Deferred beyond gate '+gate,applicability='unsupported role for this milestone')
        for platform,summary_row in by_platform.items():
            reasons=Counter()
            if lock['replay06'] and gate!='06':
                summary_row.update(status='inapplicable',reason='Historical replay only',partial=False)
                continue
            for adapter,keys in probes.GATES[gate].items():
                name=platform+'-'+adapter
                for key in keys:
                    state=statuses.get((name,key))
                    if state!='passed':
                        reasons['failed assertion' if state=='failed' else 'future dependency' if state=='blocked'
                                else 'missing producer' if not lock['builds'][name]['buildId'] else 'missing evidence']+=1
            summary_row.update(reasons=dict(reasons),partial=bool(summary_row['blocked'] and
                               (summary_row['passed'] or summary_row['failed'])))
        milestones[gate]=dict(title=policy['title'],scope=policy['scope'],
                              releaseAcceptance=policy['releaseAcceptance'],
                              allowedRoles=allowed_roles,blockedRoles=blocked_roles,
                              allowedWorkPackages=policy['workPackages'],
                              counts=dict(gates[gate]),byPlatform=by_platform,
                              byRole=by_role,passed=summary['verified'])
    submitted=[dict(build=b,id=k,state=v,role=catalog[k]['role'],owner=catalog[k]['owner'])
               for (b,k),v in sorted(statuses.items())]
    return dict(contract=lock['sdk']['fingerprint'],replay06=lock['replay06'],
                fullConformanceVerified=not lock['replay06'] and summarize_counts(totals)['verified'],
                lock=digest(encode(lock)),releaseEligible=False,counts=dict(totals),
                roles=roles,milestones=milestones,submitted=submitted,
                cells=grid,gaps=gaps,next=next_items,gates={k:dict(v) for k,v in gates.items()})


def save(path,value):
    with path.open('xb') as stream:
        stream.write(encode(value))
    print(file_hash(path),path)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode',choices=['artifact','lock','plan','pure','run','validate'])
    parser.add_argument('--out',type=Path,required=True)
    parser.add_argument('--gaps',type=Path,help='Optional standalone gap list for validate')
    parser.add_argument('--assets',type=Path)
    parser.add_argument('--receipt',type=Path)
    parser.add_argument('--replay06',action='store_true')
    parser.add_argument('--records',type=Path)
    parser.add_argument('--records-sha')
    parser.add_argument('--lock',type=Path)
    parser.add_argument('--lock-sha')
    parser.add_argument('--build')
    parser.add_argument('--profiles',type=Path)
    parser.add_argument('--gate',choices=[*sorted(probes.GATES,key=int),'all'],default='all')
    parser.add_argument('--platform',choices=['Mac','Win64'])
    for k in ['binary','runner','peer']:
        parser.add_argument('--'+k,type=Path)
    parser.add_argument('--result',nargs=2,action='append',default=[],metavar=('FILE','TRUSTED_SHA256'))
    a=parser.parse_args()
    require(not a.replay06 or a.mode=='lock','--replay06 is a lock option')
    require(not (a.records or a.records_sha) or a.mode=='run','Use records only with run')
    if a.mode=='artifact':
        return pins.artifact(a.out,a.assets)
    if a.mode=='lock':
        require(a.assets,'Supply verified SDK assets')
        pins.validate_assets(a.assets,a.replay06)
        if a.receipt:
            require(a.replay06 and file_hash(a.receipt)==pins.RECEIPT,'Wrong 01 receipt')
        return save(a.out,pins.resolved(pins.package.parse(a.profiles.read_bytes()) if a.profiles else {},a.replay06))
    if a.mode=='plan':
        catalog=probes.catalog()
        rows=catalog if a.gate=='all' else {k:catalog[k] for suite in probes.GATES[a.gate].values() for k in suite}
        policy=(dict(title='Complete framework conformance suite',scope='release',releaseAcceptance=True,
                     roles=list(probes.ROLES),blockedRoles=[],workPackages=sorted(probes.wp_deps()))
                if a.gate=='all' else dict(probes.POLICIES[a.gate],
                    blockedRoles=[r for r in probes.ROLES if r not in probes.POLICIES[a.gate]['roles']]))
        return save(a.out,dict(contract=pins.FP,gate=a.gate,policy=policy,profiles=probes.GATES,
                               cleanup=probes.PHASES,rows=rows))
    if a.mode=='pure':
        return save(a.out,dict(contract=pins.FP,scope='local oracles only',passed=probes.pure()))
    require(a.lock and a.lock_sha,'Use an independently pinned lock')
    lock=load_pinned(a.lock,a.lock_sha)
    validate_lock(lock)
    require(not lock['replay06'] or (a.gate=='06' and (a.mode=='run' or a.platform=='Win64')),
            'Use historical results only for Win64 gate 06')
    if a.mode=='run':
        require(a.build and a.assets and a.binary,'Supply build, assets and binary')
        result=execute(lock,a.build,a.gate,a.assets,a.binary,a.runner,a.peer,a.records,a.records_sha,a.receipt)
        states=verify(lock,result)
        save(a.out,result)
        print(Counter(states.values()))
        require(set(states.values())=={'passed'},'Producer checks incomplete or failed')
    else:
        results=[load_pinned(Path(path),sha) for path,sha in a.result]
        data=report(lock,results)
        save(a.out,data)
        if a.gaps:
            save(a.gaps,dict(lock=data['lock'],gaps=data['gaps']))
        if a.platform:
            require(a.gate!='all','--platform applies to milestone gates only, not full release acceptance')
            counts=data['milestones'][a.gate]['byPlatform'][a.platform]
        else:
            counts=data['counts'] if a.gate=='all' else data['gates'][a.gate]
        blocked_roles=[] if a.gate=='all' else data['milestones'][a.gate]['blockedRoles']
        scope='release' if a.gate=='all' else data['milestones'][a.gate]['scope']
        print(a.gate,scope,a.platform or 'all-platforms',counts,'blockedRoles='+','.join(blocked_roles),'releaseEligible=false')
        for action in ('run','supply pinned build'):
            for item in [i for i in data['next'] if i['action']==action and (a.gate=='all' or i['gate']==a.gate)
                         and (not a.platform or i['build'].startswith(a.platform+'-'))][:5]:
                print(item)
        require(counts and counts.get('passed',0)+counts.get('failed',0)+counts.get('blocked',0),'No observations selected')
        require(not counts.get('failed'),'Failed assertions')
        require(not counts.get('blocked'),'Missing or blocked evidence')


if __name__=='__main__':
    try:
        main()
    except (KeyError,IndexError,AttributeError,ValueError,TypeError,OSError,subprocess.SubprocessError) as e:
        sys.exit('Rejected: '+str(e))

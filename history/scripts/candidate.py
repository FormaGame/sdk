"""Build a closed standalone contract from proposal source. No duplicate declarations."""
import copy
from contract import (documentation, read, require, render, dump, compile_api, validate_types, signature,
                      expression, example_inventory, references, distinct, check_handoff)
import policy

GROUPS = ('types','enums','aliases','handles','callbacks')


def project(api):
    result = copy.deepcopy(api)
    result.pop("registry", None)
    result.update(version='0.2.0', status='candidate', environments=['standalone'],
                  features={'core':api['features']['core']})
    calls, deferred = {}, {}
    for ns, group in list(result['namespaces'].items()):
        active = []
        for f in group:
            key = ns+'.'+f['name']
            floor = f['minimumRuntime'].get('standalone')
            if floor not in ('0.1.0','0.2.0') or f['status']=='removed' or f['requiredFeatures'].get('standalone')!=['core']:
                deferred[key] = dict(milestone=f['milestone'], reason='later milestone, optional module or unavailable role')
                continue
            f['environments']=['standalone']
            for field in ('minimumRuntime','runtimeByEnvironment','requiredFeatures'):
                f[field]={'standalone':f[field]['standalone']}
            f['runtime']='>=0.2.0, <0.3.0'
            f['runtimeByEnvironment']['standalone']=f['runtime']
            f['minimumRuntime']['standalone']='0.2.0'
            active.append(f)
            calls[key]=f
        if active:
            result['namespaces'][ns]=active
        else:
            del result['namespaces'][ns]
    require(len(calls)==34,'Review candidate surface before changing the 34-call gate')
    calls['Tasks.Cancel']['example']='-- Pending task supplied by the native test adapter only.\nassert(Forma.Tasks.Cancel(testToken).success)'
    calls['Tasks.Cancel']['behaviour']+=' Only the test adapter supplies pending tasks in this candidate.'
    result['capabilities']=sorted({f['capability'] for f in calls.values()})
    result['errors']={k:v for k,v in api['errors'].items() if any(k in f['errors'] for f in calls.values())}
    result['enums'].update(FormaEnvironment=['shared','client'], FormaRole=['standalone'],
                           FormaMode=['standalone'], FormaResultCode=['ok']+list(result['errors']))
    known=validate_types(result)
    pending=set()
    for key,f in calls.items():
        f['related']=[name for name in f['related'] if name in calls]
        signature(f,known)
        types=[p['type'] for p in f['parameters']]+[f['returns']]+f.get('overloads',[])+f.get('additionalReturns',[])
        for t in types:
            pending.update(expression(t,known)&known)
        require(key in references(f['example'],calls),key)
    used=set()
    while pending:
        name=pending.pop()
        used.add(name)
        expressions=list(result['types'].get(name,{}).values())
        for group in ('callbacks','aliases'):
            if name in result[group]:
                expressions.append(result[group][name])
        for t in expressions:
            pending.update((expression(t,known)&known)-used)
    for group in GROUPS:
        values=result[group]
        result[group]=([n for n in values if n in used] if group=='handles'
                       else {n:t for n,t in values.items() if n in used})
    known=validate_types(result)
    for f in calls.values():
        signature(f,known)
    return result,calls,deferred


def build(base,current):
    source=base.parents[1]/'proposals/v1'
    proposal,catalog=compile_api(source,current)
    check_handoff(source,proposal,catalog)
    api,calls,deferred=project(proposal)
    lua,doc=render(api)
    doc=doc.replace('Proposed Forma 1.0.0','Standalone 0.2.0 candidate').replace('../specs/runtime.md','../../../proposals/v1/specs/runtime.md').replace('../handoffs/windows-runtime-v0.2.md','../handoffs/windows-runtime.md')
    lua=lua.replace('Proposal only','Candidate only')
    inventory=example_inventory(base/'examples',calls,sorted((base/'examples').rglob('*.lua')))
    require(all(entry['packageRuntime']=='^0.2.0' for entry in inventory.values()),'Candidate runtime range')
    host=policy.validate(read(base/'operator/security.json'))
    for file,entry in inventory.items():
        grants=policy.effective(host,'demo.'+file.split('/')[0],'standalone',entry['capabilities'],api['capabilities'],api['capabilities'])
        require(grants==set(entry['capabilities']),file+' policy mismatch')
    cfg=base/'operator/config/demo.shop'
    layers={p.stem:read(p) for p in cfg.glob('*.json') if p.stem!='rules'}
    for role in ('standalone','server'):
        policy.snapshot(read(cfg/'rules.json'),layers,role)
    cases=read(base/'conformance/scenarios.json')
    validate_cases(cases,calls,api['capabilities'])
    sections = [base/'handoffs/windows-runtime.md',base.parents[1]/'specs/native-compatibility.md',
                source/'handoffs/windows-runtime-v0.2.md',source/'handoffs/security.md',
                base/'operator/README.md',base/'conformance/README.md']
    import re
    windows = '\n'.join(re.sub(r'\[([^\]]+)\]\([^)]+\)',r'\1',p.read_text(encoding='utf8')) for p in sections)
    windows += '\n## Closed standalone reference\n\n'+re.sub(r'\[([^\]]+)\]\([^)]+\)',r'\1',doc)
    return {'windows.md':windows,'docs.json':dump(documentation(api,calls)), 'api.json':dump(api),'lua/forma.lua':lua,'reference.md':doc,'examples.json':dump(inventory),
            'deferred.json':dump(deferred),'compatibility.json':dump(dict(status='candidate',sdk='0.2.0',
              runtime='^0.2.0',role='standalone',lua='5.4',manifest=1,capabilities=api['capabilities'],
              functions={k:dict(grant=f['capability'],status=f['nativeStatus'],tests=[s['id'] for s in cases if s['api']==k]) for k,f in calls.items()}))}


def validate_cases(cases,calls,capabilities):
    distinct([s['id'] for s in cases])
    require({s['api'] for s in cases}==calls.keys(),'Scenario coverage')
    for s in cases:
        require(s['revision']=='0.2.0-1' and s['role']=='standalone' and s['features']==['core'],s['id'])
        require(set(s['grants'])<=set(s['requested'])<=set(capabilities),s['id'])
        require(s['resources'][0]=='test.owner' and s['expect']['cleanup']==dict(handles=0,callbacks=0,jobs=0,states=0),s['id'])
        distinct(s['requested'])
        distinct(s['grants'])
        require(isinstance(s['expect']['events'],list) and isinstance(s['expect']['mutations'],dict),s['id'])
        initial=s['initial']
        require(set(initial)<={'config','provider','locale','locales'},s['id'])
        if 'provider' in initial:
            provider=initial['provider']
            require(provider['state'] in ('running','unrelated','stopping') and
                    provider['direct'] is (provider['state']!='unrelated'),s['id'])
            provided=references(provider['script'],calls)
            require({calls[k]['capability'] for k in provided}<=set(provider['grants'])<=set(capabilities),s['id'])
            require('test.provider' in s['resources'],s['id'])
        used=set()
        clock=0
        for step in s['operations']:
            op=step['op']
            require(op in ('lua','tick','start','stop','reload','foreign','job','revoke'),s['id'])
            if op=='revoke':
                require(step['value'] in s['grants'],s['id'])
            if op=='tick':
                require(type(step['value']) is int and step['value']>=clock,s['id'])
                clock=step['value']
            if op=='lua':
                used.update(references(step['source'],calls))
        require(s['api'] in used and {calls[k]['capability'] for k in used}<=set(s['requested']),s['id'])


def syntax(base,compiler):
    import subprocess
    for s in read(base/'conformance/scenarios.json'):
        sources=[op['source'] for op in s['operations'] if op['op']=='lua']
        if 'provider' in s['initial']:
            sources.append(s['initial']['provider']['script'])
        for source in sources:
            subprocess.run([compiler,'-p','-'],input=source.encode(),check=True)

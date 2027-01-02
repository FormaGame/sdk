"""Reproduce consumer vectors and issue a lock only for an exact clean SDK build."""
import base64
from copy import deepcopy
from framework import PUBLIC, source_paths

from contract import read, require
from server import EXAMPLES, FP, ROOT, RULES, package, profile, schema
import server_delivery as delivery
from server_runtime import Control

INSTANCE='a'*32
SESSION='b'*32
PLAYER='8f83940f-458b-fc4e-9349-44a0fbe2c2ae'
MAP='/Game/Maps/Greybox'
ORIGIN='https://content.example.invalid'
GRANTS=['network.client','log']


def vectors():
    peer=dict(player=PLAYER,connection='c'*32)
    discovery=dict(schema=1,instance=INSTANCE,profile='two-player',pid=100,endpoint='d'*32,
                   buildId='fixture.server',framework='1.0.0',fingerprint=FP,protocols=[1])
    cases={
        'hello':(dict(versions=[1],framework='1.0.0',fingerprint=FP),dict(selected=1,methods=list(schema.BASE_METHODS))),
        'health':({},dict(alive=True,uptimeMs=1000)),
        'readiness':({},dict(ready=True,state='ready')),
        'status':({},dict(state='ready',players=1,capacity=2,maintenance=False)),
        'players.list':({},dict(players=[peer])),
        'players.kick':(peer,dict(accepted=True)),
        'logs.read':(dict(after=2),dict(records=[dict(sequence=3,timeMs=500,level='info',code='ready',source='host')],dropped=0)),
        'resources.list':(dict(offset=0),dict(resources=[dict(resource='demo.echo',state='running',generation=1)])),
        'config.validate':(dict(sha256=package.digest((EXAMPLES/'two-player/server.toml').read_bytes())),dict(valid=True,issues=[])),
        'stats':({},dict(tickUs=4200,memoryBytes=1024,rxBytes=50,txBytes=40)),
        'shutdown':({},dict(state='draining')),
        'restart':({},dict(state='draining'))
    }
    frames=[]
    def add(method,body,result):
        base=dict(v=1,instance=INSTANCE,id=len(frames)+1,method=method)
        frames.append(dict(request=dict(**base,kind='request',timeoutMs=5000,body=body),
                           response=dict(**base,kind='result',body=result)))
    for method,(body,result) in cases.items():
        add(method,body,result)
    for op in RULES['lifecycle']:
        refresh=op=='refresh'
        body=dict(action=op) if refresh else dict(action=op,resource='demo.echo',generation=1)
        add('resources.manage',body,dict(changed=op not in ('ensure','start','refresh'),
                                      generation=0 if refresh else 2 if op in ('restart','reload') else 1))
    errors=[dict(v=1,instance=INSTANCE,id=22,method='resources.manage',kind='error',code=code)
            for code in schema.ERROR['enum']]
    return dict(discovery=discovery,exchanges=frames,errors=errors)


def manifests():
    binary=b'Non-executable SDK test data\n'
    path='Forma/Binaries/Win64/FormaServer.exe'
    blob=package.archive({path:binary})
    common=dict(schema=1,framework='1.0.0',fingerprint=FP)
    artifact=dict(**common,kind='forma-server',buildId='fixture.server',revision='1'*40,platform='Win64',
        architecture='x86_64',configuration='Development',
        provenance=dict(channel='engineering',state='clean',patchSha256=None),
        engine=dict(distribution='source',version='5.8.4',changelist=58902052,revision='2'*40,metadata='fixture'),
        bytes=len(blob),sha256=package.digest(blob),entrypoint=path,
        requiredFiles=[dict(path=path,sha256=package.digest(binary),bytes=len(binary))],
        requirements=dict(os='Windows 11',freeBytes=1048576,management=1,dependencies=[]))
    client=base64.b64decode((EXAMPLES/'client.forma.b64').read_bytes().strip(),validate=True)
    content=dict(**common,kind='forma-client-content',session=SESSION,epoch=1,map=MAP,
        mapSha256=package.digest(b'fixture cooked Greybox'),
        networkSha256=package.digest((EXAMPLES/'two-player/operator/network.json').read_bytes()),
        packages=[dict(id='demo.echo',role='client',version='1.0.0',bytes=len(client),sha256=package.digest(client),
                       origin=ORIGIN,dependencies=[],grants=GRANTS)])
    return artifact,blob,content,client


def maintenance(control,artifact):
    hello,health,status=[control['exchanges'][i] for i in (0,1,3)]
    manage=control['exchanges'][-1]['request']
    def error(request,code):
        return dict({k:request[k] for k in ('v','instance','id','method')},kind='error',code=code)
    return dict(serial=[hello,health,status],overlap=dict(first=health,second=status['request'],
                parsed=error(status['request'],'busy'),unreadable='close'),
                stale=dict(request=manage,currentGeneration=2,response=error(manage,'conflict')),
                expired=dict(request=health['request'],response=error(health['request'],'timeout')),
                access=dict(valid=dict(version=1,everyone=dict(allow=[],deny=[],roles=[]),players={}),
                    invalid=[dict(version=1,everyone=dict(allow=[]),players={}),
                             dict(version=1,everyone=dict(allow=[],deny=[],roles=[]),players={'invalid':{}})]),
                invalidPins=[{'permissions.json':'1'*64},{'../selection.json':'2'*64},{'selection.json':'bad'}],
                modified=dict(artifact,provenance=dict(state='modified',channel='engineering',
                    patchSha256=package.digest(b'illustrative patch bytes'))),
                invalidProvenance=[dict(state='modified',channel='production',patchSha256='1'*64),
                    dict(state='modified',channel='engineering',patchSha256=None),
                    dict(state='clean',channel='engineering',patchSha256='2'*64)])


def admission_vectors(control):
    import admission
    record=dict(id='9'*32,player=PLAYER,action='ban',reason='conduct',by='operator:local',atMs=1000,untilMs=0)
    ledger=dict(version=1,profile='verified',generation=1,records=[record])
    providers=dict(schema=1,providers={'example':dict(issuer='https://accounts.example.org',
        audience='forma',adapter='oidc',keys='https://accounts.example.org/keys')})
    hello=deepcopy(control['exchanges'][0])
    hello['request']['body']['extensions']=['admission.1']
    hello['response']['body']['methods']=list(schema.OPS)
    methods=list(schema.ADMISSION_OPS)
    page=dict(generation=7,offset=0)
    member=dict(generation=7,reason='operator review',player=PLAYER)
    actor=dict(player=PLAYER,connection='3'*32,stage='connected',sinceMs=1234,verified=True)
    ticket=dict(ticket='4'*32,player=PLAYER,position=1,sinceMs=1000)
    values={
        'admission.capabilities':({},dict(generation=7,methods=methods)),
        'admission.status':({},dict(generation=7,mode='whitelist',identity='verified',verificationAvailable=True,
            visibility='private',maintenance=False,address='127.0.0.1:7777#'+'6'*64,connected=1,entering=0,
            held=1,waiting=1,free=0,reserved=1,capacity=2)),
        'admission.players':(page,dict(generation=7,total=1,players=[actor])),
        'admission.queue':(page,dict(generation=7,total=1,tickets=[ticket])),
        'bans.list':(page,dict(generation=7,total=1,records=[record]))
    }
    changes={'admission.remove':dict(member,ticket=ticket['ticket']),
             'admission.maintenance':dict(generation=7,reason='upgrade',enabled=True),
             'admission.reserved':dict(generation=7,reason='capacity',slots=2),
             'bans.add':dict(member,durationSeconds=600),'bans.remove':member}
    for group in ('priority','whitelist'):
        values[group+'.list']=(page,dict(generation=7,total=1,players=[PLAYER]))
        for op in ('add','remove'):
            changes[group+'.'+op]=member
    for name,body in changes.items():
        values[name]=(body,dict(generation=8,changed=True,auditId='5'*32))
    pairs=[]
    for i,method in enumerate(methods,2):
        req,res=values[method]
        base=dict(v=1,instance=INSTANCE,id=i,method=method)
        pairs.append(dict(request=dict(**base,kind='request',timeoutMs=5000,body=req),
                          response=dict(**base,kind='result',body=res)))
    bad=[]
    for pair in pairs:
        broken=deepcopy(pair)
        broken['response']['body']['assertion']='forbidden'
        bad.append(broken)
    stale=deepcopy(next(p for p in pairs if p['request']['method']=='bans.add'))
    stale['response'].pop('body')
    stale['response'].update(kind='error',code='conflict')
    admission.active(ledger,'verified',1001)
    return dict(hello=hello,independent=pairs,invalid=bad,stale=stale),ledger,providers


def generate():
    artifact,blob,content,_=manifests()
    control=vectors()
    exchanges,ledger,providers=admission_vectors(control)
    row=content['packages'][0]
    publisher=dict(schema=1,framework='1.0.0',fingerprint=FP,kind='forma-publisher',
        channel='engineering',publisher=package.key_id(delivery.FIXTURE),package=row['id'],
        version=row['version'],role=row['role'],sha256=row['sha256'])
    invalid=dict(moderation=dict(ledger,profile='../bad'),publisher=dict(publisher,package='*'),
                 providers=dict(providers,secret='forbidden'),artifact=dict(artifact,kind='resource'),content=deepcopy(content),
                 control=dict(control['exchanges'][0]['request'],token='forbidden'),
                 network=dict(schema=1,routes={'demo.echo':dict(toServer=dict(echo=dict(kind='post',fields={'sender':'string'})))}))
    invalid['content']['packages'][0]['role']='server'
    invalid['access']=dict(version=1,everyone=dict(allow=['*'],deny=[],roles=[]),players={})
    invalid['discovery']=dict(control['discovery'],endpoint='https://invalid.example')
    invalid['server']=dict(schema=1,profile='invalid',secret='forbidden')
    outputs={'maintenance.json':package.encode(maintenance(control,artifact)),'control.json':package.encode(control),'invalid.json':package.encode(invalid),
             'server.zip.b64':base64.b64encode(blob)+b'\n'}
    config=(EXAMPLES/'greybox/server.toml').read_text().replace('profile = "greybox"','profile = "verified"')
    config=config.replace('[admission]','[identity]\nmode = "verified"\nprovider = "example"\n\n[admission]\ndecisionSeconds = 30\ngraceSeconds = 45')
    outputs.update({'admission.json':package.encode(exchanges),'moderation.json':package.encode(ledger),
                    'providers.json':package.encode(providers),'verified/server.toml':config.encode(),
                    'invalid-identity.toml':config.replace('provider = "example"','fallback = "development"').encode()})
    for name,doc in [('artifact',artifact),('content',content),('publisher',publisher)]:
        raw=package.encode(doc)
        key,sig=package.crypto('fixture',raw).split()
        require(key==delivery.FIXTURE,'Wrong engineering key')
        outputs[name+'.json']=raw
        outputs[name+'.sig']=package.encode(dict(schema=1,algorithm='Ed25519',key_id=package.key_id(key),signature=sig))
    from deployment_fixtures import examples
    outputs.update({'deployment/'+name:data for name,data in examples().items()})
    return outputs


def verify(folder):
    for name,data in generate().items():
        require((folder/name).read_bytes()==data,'Regenerate '+name)
    for example in ('greybox','two-player','verified'):
        profile(folder/example)
    control=read(folder/'control.json')
    import admission
    from server import toml, check_config
    require(admission.identity(toml((folder/'verified/server.toml').read_bytes()),
                               read(folder/'providers.json'),'example')=='verified','Identity configuration')
    try:
        check_config(toml((folder/'invalid-identity.toml').read_bytes()))
    except SystemExit:
        pass
    else:
        raise SystemExit('Accepted identity fallback')
    extra=read(folder/'admission.json')
    for pair in extra['independent']+[extra['stale']]:
        session=Control(control['discovery'],True,schema.OPS)
        for item in [extra['hello'],pair]:
            session.request(item['request'],0)
            expected=item['response'].get('code','ok')
            require(session.response(item['response'],1)==expected,'Admission control')
    for pair in extra['invalid']:
        try:
            schema.validate(schema.SCHEMAS['control'],pair['response'])
        except SystemExit:
            continue
        raise SystemExit('Invalid admission frame accepted')
    for pair in control['exchanges']:
        session=Control(control['discovery'],True,schema.OPS)
        for item in ([control['exchanges'][0]] if pair['request']['id']!=1 else [])+[pair]:
            session.request(item['request'],0)
            require(session.response(item['response'],1)=='ok','Control exchange')
    for msg in control['errors']:
        schema.validate(schema.SCHEMAS['control'],msg)
    for kind,value in read(folder/'invalid.json').items():
        try:
            schema.validate(schema.SCHEMAS[kind],value)
        except SystemExit:
            continue
        raise SystemExit('Invalid fixture accepted '+kind)
    def verified(name):
        return delivery.signed((folder/(name+'.json')).read_bytes(),(folder/(name+'.sig')).read_bytes(),
                               delivery.FIXTURE,name,fixture=True)
    from deployment import approve, digest, outcome, plan, resolve
    base=folder/'deployment'
    recipe=read(base/'recipe.json')
    definitions={'demo.voting':read(base/'settings.json')}
    remote=approve((base/'remote.json').read_bytes(),(base/'remote.sig').read_bytes(),delivery.FIXTURE,
                   {'demo.voting':('community','demo.local',package.key_id(delivery.FIXTURE))},
                   ['https://recipes.example.invalid'],fixture=True)
    require(resolve(remote,definitions=definitions)==resolve(recipe,definitions=definitions),'Recipe pins')
    proposed=read(base/'plan.json')
    before=read(base/'inventory.json')
    tx=read(base/'transaction.json')
    after=plan(proposed,before,recipe,definitions,(base/'voting.lock').read_bytes(),
               proposed['components'],65536,profile_digest=digest('staged profile'))
    require(after==tx['installed'],'Installation inventory')
    outcome(proposed,before,after,tx['events'],read(base/'result.json'))
    outcome(proposed,before,after,tx['events'][:-1],tx['rollback'])
    verified('publisher')
    artifact=verified('artifact')
    host=dict(artifact,**artifact['requirements'])
    delivery.artifact(artifact,base64.b64decode((folder/'server.zip.b64').read_bytes()),host)
    manifest=verified('content')
    row=manifest['packages'][0]
    context=dict(manifest,admitted=True,origins=[ORIGIN],offline=False,quota=67108864)
    delivery.join(manifest,context,{}, {row['sha256']:base64.b64decode((folder/'client.forma.b64').read_bytes())},
                  {'demo.echo':set(GRANTS)},1)
    print('Verified server profiles, control exchanges and engineering delivery fixtures')


def lock(folder):
    import integration_lock as pins
    require(not package.git('status','--porcelain'),'Use a clean source checkout')
    pins.validate_assets(folder)
    source=package.git('rev-parse','HEAD')
    build=pins.distribution(False)
    inputs={name:package.digest(data) for name,data in package.files().items()}
    result=dict(publicDescriptors=PUBLIC,archiveEntries=inputs,
        contractSources={k:p.relative_to(ROOT).as_posix() for k,p in source_paths().items()},
        normalization='scripts/framework.py public() and normalized(). Rewrite bindings.types to ../schemas/api.json before hashing.',
        schema=1,assignment='09D',framework='1.0.0',source=source,fingerprint=FP,
        sdkArchiveSha256=build['buildId'],artifacts=build['artifacts'],directory=folder.resolve().relative_to(ROOT).as_posix(),
        fixtureTrustOnly=True,releaseEligible=False,management=1,developer=[1,2],manifest=1,resourceLock=1,
        schemas=['schemas/server/'+k+'.schema.json' for k in schema.SCHEMAS],
        rules='contract/v1/server/rules.json',fixtures='fixtures/server',
        examples=['fixtures/server/'+k+'/server.toml' for k in ('greybox','two-player','verified')],
        commands=['python3 scripts/generate.py --check','python3 scripts/feedback.py --check',
                  'python3 scripts/server.py fixtures fixtures/server','python3 -m unittest discover -s tests',
                  'python3 scripts/package.py --check',
                  'python3 scripts/package.py --verify dist/framework/1.0.0 --fixture --public-key "$(cat distribution/fixtures/public.key)" --extract dist/inspectAdmission'],
        **read(ROOT/'integration/09D-consumers.json'))
    return result


if __name__=='__main__':
    for name,data in generate().items():
        (EXAMPLES/name).parent.mkdir(exist_ok=True)
        (EXAMPLES/name).write_bytes(data)
    digest=package.digest(package.archive(package.files()))
    (ROOT/'integration/archive.sha256').write_bytes((digest+'  forma-sdk-1.0.0.zip\n').encode())

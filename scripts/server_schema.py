"""Editable closed JSON Schema definitions for server, local control and delivery."""
from contract import require
from development import PKG
import re


def obj(**fields):
    return dict(type='object', properties=fields, required=list(fields), additionalProperties=False)


def text(length=128, pattern=None, minimum=1):
    result=dict(type='string', minLength=minimum, maxLength=length, pattern=r'^[^\x00-\x1f\x7f]*$')
    if pattern:
        result['pattern']='^'+pattern+'$'
    return result


def integer(low=0, high=9007199254740991):
    return dict(type='integer',minimum=low,maximum=high)


def arr(item, high=128, low=0):
    return dict(type='array',items=item,minItems=low,maxItems=high,uniqueItems=True)


def mapping(key,value,limit):
    return dict(type='object',propertyNames=key,additionalProperties=value,maxProperties=limit)


def enum(*values):
    return dict(type='string',enum=list(values))


def literal(value):
    return {'const':value}


BOOL={'type':'boolean'}
SHA=text(64,'[a-f0-9]{64}')
TOKEN=text(32,'[a-f0-9]{32}')
ID=text(128,PKG['pattern'][1:-1])
KEY=text(128,r'[a-zA-Z_][a-zA-Z0-9_.-]*')
PLAYER=text(36,'[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}')
PROFILE=text(48,'[a-z][a-z0-9_-]*')
VERSION=text(128,r'(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)(?:-[0-9A-Za-z.-]+)?(?:\+[0-9A-Za-z.-]+)?')
FILE=text(240,r'[a-zA-Z0-9_][a-zA-Z0-9_.-]*(?:/[a-zA-Z0-9_][a-zA-Z0-9_.-]*)*')
ONE=literal(1)
FRAMEWORK=literal('1.0.0')
CAP=text(96,r'[a-z]+(?:\.[a-z]+)*')
ACCESS_KEY={**KEY,'not':{'pattern':r'[\r\n]'}}
RIGHTS=obj(allow=arr(ACCESS_KEY),deny=arr(ACCESS_KEY),roles=arr(ACCESS_KEY))
ACCESS=obj(version=ONE,everyone=RIGHTS,players=mapping(PLAYER,RIGHTS,4096))
FIELDS=mapping(text(64,r'(?!(?:sender|requestId)$)[a-zA-Z_][a-zA-Z0-9_]*'),
               enum('string','integer','number','boolean'),64)
ROUTE={'oneOf':[obj(kind=literal('post'),fields=FIELDS),
                obj(kind=literal('request'),fields=FIELDS,reply=FIELDS)]}
DIRECTIONS=dict(obj(toServer=mapping(KEY,ROUTE,256),toClient=mapping(KEY,ROUTE,256)),
                required=[],minProperties=1)
NETWORK=obj(schema=ONE,routes=mapping(ID,DIRECTIONS,256))
OPERATOR_PATH=text(240,r'(?:selection\.json|config/[a-z0-9][a-z0-9._-]*/(?:(?:rules|defaults|overrides|environment|server)|locales/[a-z]{2,3}(?:-[A-Z]{2})?)\.json)')
OPERATOR=obj(network=SHA,security=SHA,access=SHA)
OPERATOR['properties']['files']=mapping(OPERATOR_PATH,SHA,1024)
SERVER=obj(schema=ONE,profile=PROFILE,name=text(80),description=text(256,minimum=0),
    map=text(160,r'/Game/(?:[A-Za-z0-9_]+/)*[A-Za-z0-9_]+'),experience=enum('none','experience'),
    bind=text(45,r'[a-fA-F0-9:.]+'),port=integer(1,65535),maxPlayers=integer(1,128),
    tickHz=integer(10,120),visibility=enum('public','private','unlisted'),
    admission=obj(mode=enum('anyone','script','nobody','whitelist'),whitelist=arr(PLAYER,4096),
                  queue=integer(0,1024),reserved=integer(0,128),priority=arr(PLAYER),maintenance=BOOL),
    resources=obj(start=arr(ID,256),lockSha256={'oneOf':[literal('none'),SHA]}),
    operator=OPERATOR,
    logging=obj(level=enum('info','warn','error'),retentionDays=integer(1,90)),
    shutdown=obj(graceSeconds=integer(1,300),restartUTC=arr(text(5,r'(?:[01][0-9]|2[0-3]):[0-5][0-9]'),24)),
    storage=obj(mode=enum('memory','persistent'),quotaMiB=integer(1,1048576)))
FILE_INFO=obj(path=FILE,sha256=SHA,bytes=integer(1,2**40))
PROVENANCE={'oneOf':[
    obj(channel=enum('engineering','production'),state=literal('clean'),patchSha256=literal(None)),
    obj(channel=literal('engineering'),state=literal('modified'),patchSha256=SHA)]}
ARTIFACT=obj(provenance=PROVENANCE,schema=ONE,kind=literal('forma-server'),framework=FRAMEWORK,fingerprint=SHA,
    buildId=KEY,revision=text(40,'[0-9a-f]{40}'),platform=enum('Win64','Linux','Mac'),
    architecture=enum('x86_64','arm64'),configuration=enum('Development','Shipping'),
    engine=obj(distribution=literal('source'),version=VERSION,changelist=integer(),
               revision=text(40,'[0-9a-f]{40}'),metadata=text(180)),
    sha256=SHA,bytes=integer(1,2**40),entrypoint=FILE,requiredFiles=arr(FILE_INFO,65536,1),
    requirements=obj(os=text(80),freeBytes=integer(1),management=ONE,dependencies=arr(KEY)))
PACKAGE=obj(id=ID,version=VERSION,role=literal('client'),sha256=SHA,bytes=integer(1,67108864),
            dependencies=arr(ID,256),grants=arr(CAP,141),origin=text(253,r'https://[a-z0-9.-]+'))
CONTENT=obj(schema=ONE,kind=literal('forma-client-content'),framework=FRAMEWORK,fingerprint=SHA,
            session=TOKEN,epoch=integer(1),map=SERVER['properties']['map'],mapSha256=SHA,
            networkSha256=SHA,packages=arr(PACKAGE,256))
EMPTY=obj()
STATE=enum('starting','ready','draining','stopped','failed')
RESOURCE=ID
OP=enum('refresh','ensure','start','stop','restart','reload')
DISCOVERY=obj(schema=ONE,instance=TOKEN,profile=PROFILE,pid=integer(1),endpoint=TOKEN,
              buildId=KEY,framework=FRAMEWORK,fingerprint=SHA,protocols=arr(integer(1,255),8,1))
ERROR=enum('unauthorized','unsupported_version','incompatible','unsupported','invalid_request','not_found',
           'timeout','busy','conflict','dependency_failed','reload_failed','restart_required','internal')
LOG=obj(sequence=integer(1),timeMs=integer(),level=enum('info','warn','error'),
        code=KEY,source=KEY)
PEER=obj(player=PLAYER,connection=TOKEN)
OPS={
    'hello':(obj(versions=arr(integer(1,255),8,1),framework=FRAMEWORK,fingerprint=SHA),
             obj(selected=ONE,methods=arr(KEY,32,1))),
    'health':(EMPTY,obj(alive=BOOL,uptimeMs=integer())),
    'readiness':(EMPTY,obj(ready=BOOL,state=STATE)),
    'status':(EMPTY,obj(state=STATE,players=integer(0,128),capacity=integer(1,128),maintenance=BOOL)),
    'players.list':(EMPTY,obj(players=arr(PEER))),
    'players.kick':(PEER,obj(accepted=literal(True))),
    'logs.read':(obj(after=integer()),obj(records=arr(LOG,32),dropped=integer())),
    'resources.list':(obj(offset=integer(0,256)),obj(resources=arr(obj(resource=ID,
        state=enum('running','stopped','failed'),generation=integer()),64))),
    'resources.manage':({'oneOf':[obj(action=literal('refresh')),obj(action=enum(*OP['enum'][1:]),
                         resource=RESOURCE,generation=integer())]},obj(changed=BOOL,generation=integer())),
    'config.validate':(obj(sha256=SHA),obj(valid=BOOL,issues=arr(KEY,32))),
    'shutdown':(EMPTY,obj(state=literal('draining'))),
    'restart':(EMPTY,obj(state=literal('draining'))),
    'stats':(EMPTY,obj(tickUs=integer(),memoryBytes=integer(),rxBytes=integer(),txBytes=integer()))
}



# Admission v1 is negotiated on control 1. A baseline hello never advertises these methods.
BASE_METHODS=tuple(OPS)
OPS['hello'][0]['properties']['extensions']=arr(literal('admission.1'),1,1)
MODE=enum('development','verified')
ISSUER=text(256,r'https://[a-zA-Z0-9.-]+(?:/[a-zA-Z0-9._~-]+)*')
IDENTITY={'oneOf':[obj(mode=literal('development')),obj(mode=literal('verified'),provider=KEY)]}
PROVIDERS=obj(schema=ONE,providers=mapping(KEY,obj(issuer=ISSUER,audience=text(128),
              adapter=KEY,keys=ISSUER),32))
SERVER['properties']['identity']=IDENTITY
ADMISSION=SERVER['properties']['admission']
ADMISSION['properties'].update(decisionSeconds=integer(5,120),graceSeconds=integer(0,300),priorityResource=ID)
REASON=text(128)
RECORD=obj(id=TOKEN,player=PLAYER,action=enum('ban','unban','kick'),reason=REASON,
           by=text(192,r'(operator|resource|manager):[A-Za-z0-9_.-]+'),atMs=integer(1),untilMs=integer())
MODERATION=obj(version=ONE,profile=PROFILE,generation=integer(),records=arr(RECORD,20000))
PUBLISHER=obj(schema=ONE,kind=literal('forma-publisher'),framework=FRAMEWORK,fingerprint=SHA,
              publisher=SHA,channel=enum('engineering','production'),package=ID,version=VERSION,
              role=enum('full','client','server'),sha256=SHA)
GEN=integer()
PAGE=obj(generation=GEN,offset=integer(0,65536))
ACK=obj(generation=GEN,changed=BOOL,auditId=TOKEN)
MEMBER=obj(generation=GEN,reason=REASON,player=PLAYER)
PLAYER_PAGE=obj(generation=GEN,total=integer(0,4096),players=arr(PLAYER,32))
ADMISSION_OPS={
    'admission.capabilities':(EMPTY,None),
    'admission.status':(EMPTY,obj(generation=GEN,mode=ADMISSION['properties']['mode'],identity=MODE,
        verificationAvailable=BOOL,visibility=SERVER['properties']['visibility'],maintenance=BOOL,
        address=text(330,r'[A-Za-z0-9.\[\]:-]+:[0-9]{1,5}#[a-f0-9]{64}'),
        connected=integer(0,128),entering=integer(0,128),held=integer(0,128),waiting=integer(0,1024),
        free=integer(0,128),reserved=integer(0,128),capacity=integer(1,128))),
    'admission.players':(PAGE,obj(generation=GEN,total=integer(0,1168),players=arr(
        obj(player=PLAYER,connection=TOKEN,stage=enum('deciding','queued','entering','connected'),
            sinceMs=integer(),verified=BOOL),32))),
    'admission.queue':(PAGE,obj(generation=GEN,total=integer(0,1024),tickets=arr(
        obj(ticket=TOKEN,player=PLAYER,position=integer(1,1024),sinceMs=integer()),32))),
    'admission.remove':(obj(generation=GEN,ticket=TOKEN,player=PLAYER,reason=REASON),ACK),
    'admission.maintenance':(obj(generation=GEN,enabled=BOOL,reason=REASON),ACK),
    'admission.reserved':(obj(generation=GEN,slots=integer(0,128),reason=REASON),ACK),
    'bans.list':(PAGE,obj(generation=GEN,total=integer(0,20000),records=arr(RECORD,32))),
    'bans.add':(obj(generation=GEN,player=PLAYER,reason=REASON,durationSeconds=integer(0,3155760000)),ACK),
    'bans.remove':(MEMBER,ACK)
}
for group in ('whitelist','priority'):
    ADMISSION_OPS[group+'.list']=(PAGE,PLAYER_PAGE)
    for action in ('add','remove'):
        ADMISSION_OPS[group+'.'+action]=(MEMBER,ACK)
ADMISSION_OPS['admission.capabilities']=(EMPTY,obj(generation=GEN,methods=arr(enum(*ADMISSION_OPS),len(ADMISSION_OPS),1)))
OPS.update(ADMISSION_OPS)


def envelopes():
    forms=[]
    for method,(request,result) in OPS.items():
        base=dict(v=ONE,instance=TOKEN,id=integer(1),method=literal(method))
        forms.append(obj(**base,kind=literal('request'),timeoutMs=integer(1,30000),body=request))
        forms.append(obj(**base,kind=literal('result'),body=result))
    forms.append(obj(v=ONE,instance=TOKEN,id=integer(1),method=KEY,kind=literal('error'),code=ERROR))
    return {'oneOf':forms}


# Deployment inputs are inert data. No generic URL, path, hook or command fields.
SETTING=text(96,r'[a-z][a-z0-9_]*(?:\.[a-z][a-z0-9_]*)*')
NUMBER=dict(type='number',minimum=-9007199254740991,maximum=9007199254740991)
SCALAR={'oneOf':[BOOL,NUMBER,text(1024,minimum=0)]}
VALUE={'oneOf':[SCALAR,arr(SCALAR,128)]}
FIELD=obj(key=SETTING,label=text(),description=text(512),group=SETTING,order=integer(0,999),
          kind=enum('boolean','integer','number','string','array','secret'),
          visibility=enum('public','server'),required=BOOL,apply=enum('reload','restart'))
FIELD['properties'].update(default=VALUE,min=NUMBER,max=NUMBER,minLength=integer(0,1024),
                           maxLength=integer(0,1024),enum=arr(text(),128,1),
                           items=enum('boolean','integer','number','string'),
                           visibleIf=obj(key=SETTING,equals=SCALAR))
SETTINGS=obj(schema=ONE,id=ID,version=integer(1),groups=mapping(SETTING,obj(label=text(),order=integer(0,999)),64),
             fields=arr(FIELD,256,1))
PIN=obj(id=ID,version=VERSION,checksum=SHA,kind=enum('resource','bundle'),
        dependencies=mapping(ID,VERSION,256),capabilities=arr(CAP,141))
PIN['properties']['settingsSha256']=SHA
RECIPE=obj(schema=ONE,framework=FRAMEWORK,fingerprint=SHA,id=ID,version=VERSION,name=text(),
           description=text(512),publisher=ID,source=enum('local','import','community','official'),
           experience=ID,map=SERVER['properties']['map'],required=arr(ID,256),optional=arr(ID,256),
           packages=arr(PIN,256),defaults=mapping(ID,mapping(SETTING,VALUE,256),256),
           server=obj(**{k:SERVER['properties'][k] for k in ('maxPlayers','tickHz','visibility')}),
           requirements=obj(freeBytes=integer(),capabilities=arr(CAP,141)))
RECIPE['properties'].update(origin=PACKAGE['properties']['origin'],upgrade=obj(previousSha256=SHA,
                            migration=enum('review','reset')),importSha256=SHA)
PACKAGE['properties']['optional']=BOOL
COMPONENT=obj(kind=enum('server','manager','cli','client','sdk'),buildId=KEY,sha256=SHA,
              manifestSha256=SHA,channel=enum('engineering','production'),
              platform=ARTIFACT['properties']['platform'],architecture=ARTIFACT['properties']['architecture'],
              framework=FRAMEWORK,fingerprint=SHA,management=ONE)
INVENTORY=obj(schema=ONE,generation=integer(),components=arr(COMPONENT,5),
              profiles=mapping(PROFILE,SHA,1024))
PLAN=obj(schema=ONE,transaction=TOKEN,profile=PROFILE,action=enum('create','import','update'),
         inventorySha256=SHA,recipeSha256=SHA,lockSha256=SHA,profileSha256=SHA,
         components=arr(COMPONENT,3,3),selected=arr(ID,256),freeBytes=integer())
PHASES=('validate','acquire','verify','stage','activate','health','commit')
PROGRESS=obj(schema=ONE,transaction=TOKEN,sequence=integer(1),phase=enum(*PHASES))
RESULT=obj(schema=ONE,transaction=TOKEN,status=enum('installed','failed'),
           code=enum('ok','incompatible','denied','conflict','integrity','interrupted','storage','unhealthy'),
           recoverable=BOOL,rollback=enum('unneeded','restored','failed'),inventorySha256=SHA)
LOCAL=obj(schema=ONE,framework=FRAMEWORK,fingerprint=SHA,sdkSha256=SHA,lockSha256=SHA,
          project=enum('experience.toml','forma.toml'),buildId=KEY,configuration=enum('Shipping','Development'),
          versions=arr(integer(1,2),2,1),developerSupported=BOOL,developerMode=BOOL,
          trustedInstall=BOOL,authorizedLocalLaunch=BOOL,remoteSession=BOOL)
DEPLOYMENT=dict(recipe=RECIPE,settings=SETTINGS,inventory=INVENTORY,plan=PLAN,
                progress=PROGRESS,result=RESULT,localDevelopment=LOCAL)


SCHEMAS={name:{'$schema':'https://json-schema.org/draft/2020-12/schema',**value} for name,value in
         dict(server=SERVER,network=NETWORK,access=ACCESS,artifact=ARTIFACT,content=CONTENT,
              discovery=DISCOVERY,control=envelopes(),moderation=MODERATION,providers=PROVIDERS,publisher=PUBLISHER,**DEPLOYMENT).items()}


def validate(rule,value,path='$'):
    """Strict JSON subset emitted above. No numeric or Boolean coercion."""
    if 'oneOf' in rule:
        count=0
        for branch in rule['oneOf']:
            try:
                validate(branch,value,path)
            except SystemExit:
                continue
            count+=1
        require(count==1,path+' unexpected variant')
        return
    if 'const' in rule:
        require(type(value) is type(rule['const']) and value==rule['const'],path)
        return
    kind=rule['type']
    if kind=='number':
        require(type(value) in (int,float) and rule['minimum']<=value<=rule['maximum'],path)
        return
    require(type(value) is dict(object=dict,array=list,string=str,boolean=bool,integer=int)[kind],path)
    if kind=='object':
        require(rule.get('minProperties',0)<=len(value)<=rule.get('maxProperties',65536),path)
        require(set(rule.get('required',[]))<=value.keys(),path+' missing fields')
        for k,v in value.items():
            child=rule.get('properties',{}).get(k,rule['additionalProperties'])
            require(child is not False,path+' unexpected field '+k)
            if 'propertyNames' in rule:
                validate(rule['propertyNames'],k,path)
            validate(child,v,path+'.'+k)
    elif kind=='array':
        require(rule['minItems']<=len(value)<=rule['maxItems'],path)
        import json
        require(len({json.dumps(v,sort_keys=True) for v in value})==len(value),path+' duplicates')
        for i,v in enumerate(value):
            validate(rule['items'],v,path+'['+str(i)+']')
    elif kind=='integer':
        require(rule['minimum']<=value<=rule['maximum'],path)
    elif kind=='string':
        require(rule.get('minLength',0)<=len(value)<=rule.get('maxLength',256)
                and ('enum' not in rule or value in rule['enum'])
                and re.fullmatch(rule.get('pattern','.*'),value),path)
        if 'not' in rule:
            require(not re.search(rule['not']['pattern'],value),path)
        if rule==ID:
            require(all(len(part)<=63 and not re.fullmatch('con|prn|aux|nul|com[1-9]|lpt[1-9]',part)
                        for part in value.split('.')),path+' resource ID')
        value.encode('utf8')

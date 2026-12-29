"""Development IPC v1. Build closed JSON Schemas and check bounded example frames."""
import argparse
import json
from pathlib import Path
import re
import struct

from contract import distinct, dump, read, require, unique

BASE = Path(__file__).resolve().parents[1]/'protocols/development/v1'
LIMIT = 65536
MAX = 9007199254740991


def obj(**fields):
    return dict(type='object', properties=fields, additionalProperties=False, required=list(fields))


def choice(*values):
    return dict(type='string', enum=list(values))


def string(size, pattern=None):
    rule = dict(type='string', minLength=1, maxLength=size)
    if pattern:
        rule['pattern'] = '^'+pattern+'$'
    return rule


def array(item, count=64):
    return dict(type='array', items=item, maxItems=count)


def integer(low=0, high=MAX):
    return dict(type='integer', minimum=low, maximum=high)


ID = integer(1)
SESSION = string(32, '[0-9a-f]{32}')
SHA = string(64, '[0-9a-f]{64}')
PKG = string(128, '[a-z0-9]+(-+[a-z0-9]+)*([.][a-z0-9]+(-+[a-z0-9]+)*)+')
CODE = choice('unsupported_version','unauthorized','invalid_request','wrong_experience','not_found',
              'incompatible','integrity','stale','busy','denied','timeout','cancelled','already_committed',
              'reload_failed','restart_required','internal')
LEVEL = choice('info','warn','error')
V = string(96, '(0|[1-9][0-9]*)[.](0|[1-9][0-9]*)[.](0|[1-9][0-9]*)')
SUMMARY = obj(resource=PKG, generation=integer(), state=choice('discovered','validating','ready','starting',
              'running','stopping','stopped','disabled','failed'))
APPLIED = obj(resource=PKG, generation=ID, checksum=SHA)
ERROR = obj(code=CODE, message=string(512))
STATE = obj(state=choice('ready','loading','running','closing'), pending=integer(0,16))
INFO = obj(runtime=V, contract=V, lua=choice('5.4'), features=array(string(64)))
EXPERIENCE = obj(lock=SHA, epoch=integer())
ACCEPT = obj(accepted=dict(type='boolean'))
REPORT = obj(resource=PKG, code=string(64), message=string(512))
REQUESTS = {
    'session.hello': (obj(versions=dict(array(ID,8),minItems=1,uniqueItems=True), contract=V, lock=SHA), obj(selected={'const':1}, runtime=V)),
    'session.status': (obj(), STATE),
    'runtime.info': (obj(), INFO),
    'experience.status': (obj(), EXPERIENCE),
    'resources.list': (obj(cursor=integer()), obj(resources=array(SUMMARY), next=integer())),
    'resource.inspect': (obj(resource=PKG), obj(summary=SUMMARY, checksum=SHA, dependencies=array(PKG))),
    'resource.reload': (obj(resource=PKG, generation=integer(), checksum=SHA, lock=SHA), APPLIED),
    'resource.restart': (obj(resource=PKG, generation=ID), APPLIED),
    'resources.rescan': (obj(lock=SHA), EXPERIENCE),
    'logs.subscribe': (obj(minimum=LEVEL, resources=array(PKG,32)), ACCEPT),
    'diagnostics.request': (obj(resource=PKG), obj(findings=array(REPORT,16))),
    'session.cancel': (obj(request=ID), ACCEPT),
    'session.stop': (obj(), ACCEPT)
}
EVENTS = {
    'session.ready': STATE, 'session.rejected': ERROR, 'runtime.compatibility': INFO,
    'experience.loaded': EXPERIENCE, 'experience.failed': ERROR,
    'resource.started': APPLIED, 'resource.stopped': SUMMARY, 'resource.reloaded': APPLIED,
    'resource.failed': REPORT, 'resource.log': obj(resource=PKG,level=LEVEL,message=string(2048),dropped=integer()),
    'resource.error': REPORT, 'world.ready': obj(epoch=ID,map=string(128)),
    'player.ready': obj(epoch=ID), 'session.closed': obj(reason=choice('stop','exit','revoked','timeout'))
}


def variants(requests=REQUESTS, events=EVENTS):
    for name, (request, result) in requests.items():
        for kind, body in [('request',request),('result',result),('error',ERROR)]:
            yield (kind,name), obj(v={'const':1}, session=SESSION, kind={'const':kind}, id=ID,
                                   method={'const':name}, body=body)
    for name, body in events.items():
        yield ('event',name), obj(v={'const':1}, session=SESSION, kind={'const':'event'}, seq=ID,
                                  method={'const':name}, body=body)


RULES = dict(variants())


# A separately opted-in profile. The base hello has no extension fields.
INSPECT = obj(resource=PKG, generation=ID)
DIAGNOSTICS = {
    'diag.runtime': (obj(), obj(runtime=V, contract=V, engine=string(64), fingerprint=SHA,
                                role=choice('standalone','server','client'), features=array(string(64)))),
    'diag.resources': (obj(offset=integer()), obj(entries=array(obj(summary=SUMMARY, version=V,
                            dependenciesReady=dict(type='boolean')),32), more=dict(type='boolean'))),
    'diag.entity': (obj(resource=PKG, generation=ID, entity=string(64)),
                    obj(owner=PKG, networkId=integer(), positionMm=array(integer(-MAX),3),
                        rotationMilliDeg=array(integer(-360000,360000),3), scaleMilli=array(integer(-MAX),3),
                        components=array(string(64)), tags=array(string(64)))),
    'diag.network': (INSPECT, obj(rttMs=integer(), bytesIn=integer(), bytesOut=integer(),
                      topics=array(obj(topic=string(128), dropped=integer(), rateLimit=integer())))),
    'diag.scheduler': (INSPECT, obj(handlers=integer(), subscriptions=integer(), timers=integer(),
                        hooks=integer(), handles=integer(), pendingTasks=integer())),
    'diag.profile': (INSPECT, obj(memoryBytes=integer(), tickCpuUs=integer(),
                     callbacks=array(obj(name=string(128), count=integer(), p50Us=integer(),
                                         p95Us=integer(), maxUs=integer()),32))),
    'resource.reloadTree': (obj(resource=PKG, generation=ID, lock=SHA),
                            obj(stopped=array(SUMMARY), started=array(APPLIED), configKeys=array(string(128))))
}
DIAGNOSTIC_EVENTS = {'diag.logs':obj(resource=PKG, generation=ID, level=LEVEL, message=string(512),
                        stack=array(obj(file=string(256),line=integer(),name=string(128)),16))}
for axis in ('positionMm','rotationMilliDeg','scaleMilli'):
    DIAGNOSTICS['diag.entity'][1]['properties'][axis]['minItems']=3
EXTENSION_RULES = dict(variants(DIAGNOSTICS, DIAGNOSTIC_EVENTS))


def schema(rules=RULES):
    definitions = {}
    def intern(rule):
        if rule.get('type') == 'object':
            return dict(rule, properties={k:intern(v) for k,v in rule['properties'].items()})
        if 'const' in rule:
            return rule
        name = next((k for k,v in definitions.items() if v==rule), 'value'+str(len(definitions)))
        definitions[name]=rule
        return {'$ref':'#/$defs/'+name}
    cases = [intern(rule) for rule in rules.values()]
    return {'$schema':'https://json-schema.org/draft/2020-12/schema', '$defs':definitions, 'oneOf':cases}


def validate(rule, value):
    if 'const' in rule:
        require(type(value) is type(rule['const']) and value==rule['const'], 'Protocol literal')
        return
    kind=rule['type']
    require(type(value) is {'object':dict,'array':list,'string':str,'integer':int,'boolean':bool}[kind],kind)
    if kind=='object':
        require(value.keys()==rule['properties'].keys(), 'Unexpected fields')
        for k,v in value.items():
            validate(rule['properties'][k],v)
    elif kind=='array':
        require(rule.get('minItems',0)<=len(value)<=rule['maxItems'], 'Array limit')
        for v in value:
            validate(rule['items'],v)
        if rule.get('uniqueItems'):
            distinct(value)
    elif kind=='integer':
        require(rule['minimum']<=value<=rule['maximum'],'Integer range')
    elif kind=='string':
        require(value and len(value)<=rule.get('maxLength',2048) and '\0' not in value and
                not re.search(r'[\ud800-\udfff]',value), 'String')
        require('enum' not in rule or value in rule['enum'],'Enum')
        require('pattern' not in rule or re.fullmatch(rule['pattern'],value),'Pattern')
        if rule is PKG:
            require(all(len(part)<=63 and not re.fullmatch('con|prn|aux|nul|com[1-9]|lpt[1-9]',part)
                        for part in value.split('.')), 'Resource ID')


def decode(frame, direction, diagnostics=False):
    require(4<len(frame)<=LIMIT+4 and struct.unpack('<I',frame[:4])[0]==len(frame)-4,'Frame size')
    m=json.loads(frame[4:].decode('utf8'),object_pairs_hook=unique)
    require(isinstance(m,dict) and type(m.get('kind')) is str and type(m.get('method')) is str,'Envelope')
    key=m['kind'],m['method']
    rules = EXTENSION_RULES if diagnostics and key in EXTENSION_RULES else RULES
    require(key in rules and direction==('cli' if key[0]=='request' else 'runtime'),'Direction or method')
    validate(rules[key],m)
    return m


def frame(m):
    body=json.dumps(m,separators=(',',':'),allow_nan=False).encode()
    return struct.pack('<I',len(body))+body


def negotiate(body, contract, lock, consent):
    validate(REQUESTS['session.hello'][0],body)
    if not consent:
        return 'unauthorized'
    if 1 not in body['versions']:
        return 'unsupported_version'
    if body['contract']!=contract:
        return 'incompatible'
    return 'ready' if body['lock']==lock else 'wrong_experience'


def check_exchange(messages, diagnostics=False):
    require(messages,'Empty exchange')
    reloads=[]
    rejection=None
    pending={}
    cancelled=set()
    stopping=False
    last=seq=0
    state='init'
    session=messages[0]['session']
    for m in messages:
        kind=m['kind']
        decode(frame(m),'cli' if kind=='request' else 'runtime', diagnostics)
        require(m['session']==session and state!='closed','Foreign or closed session')
        method=m['method']
        if kind=='request':
            require(not stopping,'Request after stop')
            require((state=='init' and method=='session.hello') or
                    (state=='ready' and method!='session.hello'),'Handshake')
            require(m['id']>last and len(pending)<(16 if method=='session.cancel' else 15),'Duplicate or busy')
            if method=='session.cancel':
                target=pending.get(m['body']['request'])
                require(target and target['method'] not in ('session.cancel','session.stop'),'Missing target')
            if method=='session.stop':
                stopping=True
            last=m['id']
            pending[last]=m
            if method=='session.hello':
                state='hello'
        elif kind=='event':
            require(m['seq']==seq+1,'Event gap')
            seq+=1
            if method=='session.ready':
                require(state=='accepted' and m['body']['state']=='ready','Unexpected ready')
                state='ready'
            elif method=='session.rejected':
                require(state=='rejected' and m['body']==rejection,'Unexpected rejection')
                state='closed'
            else:
                require(state=='ready','Premature event')
                if method=='resource.reloaded':
                    require(reloads and reloads.pop(0)==m['body'],'Unacknowledged reload')
                if method=='session.closed':
                    state='closed'
        else:
            request=pending.pop(m['id'],None)
            require(request and method==request['method'],'Uncorrelated response')
            if kind=='error' and m['body']['code']=='cancelled':
                cancelled.add(m['id'])
            if kind=='result' and method=='session.cancel':
                target=request['body']['request']
                require(m['body']['accepted'] and target in cancelled,'Cancellation order')
                cancelled.remove(target)
            if kind=='result' and method=='resource.inspect':
                require(request['body']['resource']==m['body']['summary']['resource'],'Wrong resource')
            if kind=='result' and method=='resources.rescan':
                require(request['body']['lock']==m['body']['lock'],'Wrong lock')
            if kind=='result' and method=='resources.list':
                names=[r['resource'] for r in m['body']['resources']]
                require(names==sorted(set(names)),'Resource order')
            if kind=='result' and method=='resource.reloadTree':
                before = request['body']
                stopped, started = m['body']['stopped'], m['body']['started']
                names=[s['resource'] for s in started]
                distinct(names)
                require(names and names[0]==before['resource'] and
                        names==[s['resource'] for s in reversed(stopped)], 'Tree order')
                require(stopped[-1]['generation']==before['generation'] and all(
                    old['state']=='stopped' and new['generation']>old['generation']
                    for old,new in zip(reversed(stopped),started)), 'Tree generation')
            if method=='session.hello':
                if 1 not in request['body']['versions']:
                    require(kind=='error' and m['body']['code'] in ('unsupported_version','unauthorized'),'Version')
                if kind=='error':
                    rejection=m['body']
                state='accepted' if kind=='result' else 'rejected'
            if kind=='result' and method in ('resource.reload','resource.restart'):
                before,after=request['body'],m['body']
                require(before['resource']==after['resource'] and after['generation']>before['generation']
                        and before.get('checksum',after['checksum'])==after['checksum'],'Stale acknowledgement')
                if method=='resource.reload':
                    reloads.append(after)
    require(not pending and not reloads and state=='closed','Incomplete exchange')


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    target=BASE/'message.schema.json'
    content=dump(schema()).encode()
    if args.check:
        require(target.read_bytes()==content,'Stale development schema')
    else:
        target.write_bytes(content)
    extension=BASE/'diagnostics.schema.json'
    data=dump(schema(EXTENSION_RULES)).encode()
    if args.check:
        require(extension.read_bytes()==data,'Stale diagnostics schema')
    else:
        extension.write_bytes(data)
    check_exchange(read(BASE/'exchange.json'))
    print('Development v1 messages consistent')

"""IPC 2. Consent is supplied by native operator UI, never a peer message."""
import json
import struct
from pathlib import Path
from contract import read, require, distinct, dump, unique
from development import LIMIT, frame, obj, choice, SESSION, SHA, PKG, ID, string, array, integer, validate, APPLIED, ERROR
from policy import effective, shape

ROOT=Path(__file__).resolve().parents[1]
CAP=string(96, '[a-z]+([.][a-z]+)*')
REQUEST=obj(resource=PKG, capabilities=dict(array(CAP,141),uniqueItems=True,minItems=0))
BODIES={
 'session.hello':obj(versions=dict(array(ID,2),minItems=1,uniqueItems=True),contract=choice('1.0.0'),lock=SHA),
 'session.pending':obj(deadlineMs={'const':120000},packages=array(REQUEST)),
 'session.ready':obj(selected={'const':2},contract=choice('1.0.0'),lock=SHA),
 'session.denied':obj(reason=choice('operator','consent','disabled')),
 'session.timeout':obj(afterMs={'const':120000}),
 'session.revoked':obj(reason=choice('disabled','policy','folder','grants')),
 'session.failure':ERROR,
 'resource.inspect':obj(resource=PKG),
 'resource.inspected':APPLIED,
 'session.stop':obj(),
 'session.stopped':obj(),
 'resource.reload':obj(resource=PKG,generation=ID,checksum=SHA,lock=SHA),
 'resource.reloaded':APPLIED,
 'resource.failed':ERROR,
}
RULES={method:obj(v={'const':2},session=SESSION,seq=ID,method={'const':method},body=body)
       for method,body in BODIES.items()}


def schema():
    return {'$schema':'https://json-schema.org/draft/2020-12/schema','oneOf':list(RULES.values())}


def negotiate(versions):
    validate(BODIES['session.hello']['properties']['versions'],versions)
    return 2 if 2 in versions else 1 if 1 in versions else None


def player_allowed(document, permission):
    if document is None:
        return False
    shape(document,read(ROOT/'schemas/permissions.schema.json'))
    return permission in document['allow'] and permission not in document['deny']


def grants(resource, role, requested, available, ceiling, *, host=None, approval=None,
           folder=None, developer=False, trusted=False):
    known=set(read(ROOT/'contract/v1/compatibility/capabilities.json'))
    distinct(requested)
    require(role in ('standalone','client','server') and set(requested)<=known,'Invalid request')
    if host is not None:
        return effective(host,resource,role,requested,available,ceiling,trusted)
    if not trusted or role!='standalone' or not developer or not folder or not approval:
        return set()
    allowed=approval.entries.get(folder,{}).get(resource,())
    if not set(requested)<=set(allowed):
        return set()
    require(set(allowed)<=known,'Invalid stored grant')
    return set(requested).intersection(allowed,available,ceiling)


REQUESTS={'session.hello','session.stop','resource.inspect','resource.reload'}


def validate_message(m, sender):
    require(isinstance(m,dict) and isinstance(m.get('method'),str) and m['method'] in RULES,'Unexpected method')
    method=m['method']
    require(sender==('cli' if method in REQUESTS else 'runtime'),'Invalid direction')
    validate(RULES[method],m)


def decode(data, sender):
    require(4<len(data)<=LIMIT+4 and struct.unpack('<I',data[:4])[0]==len(data)-4,'Frame size')
    message=json.loads(data[4:].decode('utf8'),object_pairs_hook=unique)
    validate_message(message,sender)
    return message


class LocalApprovals:
    """Reference store for the trusted settings service. Inputs are canonical host identities."""
    def __init__(self):
        self.reset()

    def reset(self):
        self.entries={}

    def approve(self, folder, requests):
        require(folder,'Missing folder identity')
        validate(BODIES['session.pending']['properties']['packages'],requests)
        distinct([p['resource'] for p in requests])
        known=read(ROOT/'contract/v1/compatibility/capabilities.json')
        require(all(set(p['capabilities'])<=set(known) for p in requests),'Unknown request')
        self.entries[folder]={p['resource']:tuple(p['capabilities']) for p in requests}

    def revoke(self, folder):
        self.entries.pop(folder,None)

    def covers(self, folder, requests):
        allowed=self.entries.get(folder)
        return allowed is not None and all(p['resource'] in allowed and
            set(p['capabilities'])<=set(allowed[p['resource']]) for p in requests)


def exchange(messages):
    state='start'
    session=None
    pending=None
    lock=None
    seq={'cli':0,'runtime':0}
    inspected=None
    for m in messages:
        method=m['method']
        sender='cli' if method in REQUESTS else 'runtime'
        decode(frame(m),sender)
        seq[sender]+=1
        body=m['body']
        if session is None:
            session=m['session']
        require(m['session']==session and m['seq']==seq[sender],'Session replay or sequence gap')
        if state=='start':
            require(method=='session.hello' and negotiate(body['versions'])==2,'Invalid hello')
            lock=body['lock']
            state='hello'
        elif state in ('hello','pending'):
            if method=='session.pending':
                require(state=='hello','Duplicate pending')
                distinct([p['resource'] for p in body['packages']])
                known=read(ROOT/'contract/v1/compatibility/capabilities.json')
                require(all(set(p['capabilities'])<=set(known) for p in body['packages']),'Unknown request')
                state='pending'
            elif method=='session.ready':
                require(lock==body['lock'],'Changed lock')
                state='ready'
            else:
                require(method in ('session.failure','session.denied','session.timeout','session.revoked'),'Approval required')
                state='closed'
        elif state in ('ready','inspect','reload','stop') and method in ('session.revoked','session.failure'):
            state='closed'
        elif state=='ready':
            if method=='session.stop':
                state='stop'
            elif method=='resource.inspect':
                pending=body
                state='inspect'
            else:
                require(method=='resource.reload' and inspected is not None and
                        all(inspected[k]==body[k] for k in ('resource','generation')),'Inspect before reload')
                pending=body
                inspected=None
                state='reload'
        elif state=='stop':
            require(method=='session.stopped','Expected stop acknowledgement')
            state='closed'
        elif state=='inspect':
            require(method in ('resource.inspected','resource.failed'),'Expected inspection')
            inspected=None
            if method=='resource.inspected':
                require(body['resource']==pending['resource'],'Unexpected resource')
                inspected=body
            state='ready'
        elif state=='reload':
            if method=='resource.reloaded':
                require(body['resource']==pending['resource'] and body['generation']>pending['generation']
                        and body['checksum']==pending['checksum'],'Stale reload')
                lock=pending['lock']
            else:
                require(method=='resource.failed','Uncorrelated reload')
            state='ready'
        else:
            require(False,'Closed session')
    require(state in ('closed','ready'),'Incomplete exchange')
    return state


if __name__=='__main__':
    import sys
    path=ROOT/'schemas/consent.schema.json'
    data=dump(schema()).encode()
    if '--check' in sys.argv:
        require(path.read_bytes()==data,'Consent schema drift')
    else:
        path.write_bytes(data)
    for case in read(ROOT/'fixtures/consent.json'):
        require(exchange(case['messages'])==case['result'],case['id'])
    print('IPC 2 consent fixtures passed')

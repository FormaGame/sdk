"""Negotiated IPC 2 diagnostics sidecar. Base IPC schemas stay closed."""
import json
import re
import struct
from collections import deque
from contract import require, unique, read, dump
from framework import ROOT
import consent
import development as wire
from development import obj, choice, integer, string, array, PKG, SESSION, ID, LEVEL, validate

PROFILE='diagnostics.v2.1'
OUT=ROOT/'protocols/development/v2'
FP=(ROOT/'compatibility/fingerprint.sha256').read_text().strip()
FILE=string(192,r'(shared|client|server)/([A-Za-z0-9_-]+/)*[A-Za-z0-9_-]+[.]lua')
LOCATION=dict(file=FILE,line=integer(1,2147483647))
MESSAGE=string(512)
SOURCE=dict(resource=PKG,generation=ID)
BODIES={
    ('cli','logs.subscribe'):obj(minimum=LEVEL,resources=dict(array(PKG,32),uniqueItems=True)),
    ('runtime','logs.subscribe'):wire.ACCEPT,
    ('runtime','runtime.compatibility'):wire.DIAGNOSTICS['diag.runtime'][1],
    ('runtime','resource.log'):obj(**SOURCE,level=LEVEL,message=MESSAGE,dropped=integer()),
    ('runtime','resource.started'):wire.APPLIED,
    ('runtime','resource.stopped'):wire.SUMMARY,
    ('runtime','resource.error'):obj(**SOURCE,code=choice('callback_error','error','dependency_failed'),
        message=MESSAGE,dependency=string(128),
        stack=array(obj(**LOCATION),16)),
}
RULES={(sender,name):obj(v={'const':2},session=SESSION,seq=ID,method={'const':name},body=body)
       for (sender,name),body in BODIES.items()}


def negotiate(cli,runtime,version):
    return version==2 and type(cli) in (list,tuple) and type(runtime) in (list,tuple) and PROFILE in cli and PROFILE in runtime


def safe(text):
    # The sender must already have removed all private values. Reject common leaks again.
    return not re.search(r'[\x00-\x1f\x7f-\x9f/\\\\]|(?i:bearer|secret|token|password|authorization|cookie|api.key|[a-z0-9_+-]+@|[a-f0-9]{32})',text)


def decode(data,sender,enabled):
    require(4<len(data)<=wire.LIMIT+4 and struct.unpack('<I',data[:4])[0]==len(data)-4,'frame')
    m=json.loads(data[4:].decode('utf8'),object_pairs_hook=unique)
    require(type(m) is dict and type(m.get('method')) is str,'envelope')
    key=sender,m['method']
    if key not in RULES:
        return consent.decode(data,sender)
    require(enabled and len(data)<=8196,'Profile or diagnostic size')
    validate(RULES[key],m)
    body=m['body']
    if 'message' in body:
        require(safe(body['message']),'Unsafe diagnostic')
    if key[1]=='resource.error':
        if body['code']=='dependency_failed':
            validate(PKG,body['dependency'])
        else:
            require(body['dependency']=='none' and body['stack'],'Missing Lua location')
    if key[1]=='runtime.compatibility':
        require('core' in body['features'] and len(set(body['features']))==len(body['features'])
                and all(re.fullmatch('[a-z][a-z0-9.]*',v) for v in body['features'])
                and safe(body['engine']),'Unsafe compatibility record')
    if key[1]=='resource.stopped':
        require(body['state']=='stopped','Stop state')
    return m


class LogQueue:
    """Lossy queue only for logs. Assign stream sequence numbers on dequeue."""
    def __init__(self):
        self.queue=deque()
        self.dropped=0
        self.size=0

    def append(self,body):
        validate(BODIES['runtime','resource.log'],body)
        require(safe(body['message']) and body['dropped']==0,'Raw log')
        charge=len(wire.frame(body))
        while len(self.queue)>=128 or self.size+charge>65536:
            self.size-=self.queue.popleft()[1]
            self.dropped+=1
        self.queue.append((body.copy(),charge))
        self.size+=charge

    def pop(self):
        body,charge=self.queue.popleft()
        self.size-=charge
        body['dropped'],self.dropped=self.dropped,0
        return body


def exchange(records,cli=(),runtime=()):
    enabled=negotiate(cli,runtime,2)
    stream={'cli':0,'runtime':0}
    projected=stream.copy()
    base=[]
    pending=active=None
    generations={}
    compatible=False
    ready=False
    busy=False
    for record in records:
        require(set(record)=={'sender','frame'} and record['sender'] in ('cli','runtime'),'Envelope')
        sender=record['sender']
        m=decode(wire.frame(record['frame']),sender,enabled)
        name,body=m['method'],m['body']
        stream[sender]+=1
        require(m['seq']==stream[sender] and (not base or m['session']==base[0]['session']),'sequence/session')
        if name in consent.RULES:
            if pending:
                require(name in ('session.revoked','session.failure'),'Subscription outstanding')
                pending=None
            if name=='session.ready':
                ready=True
            if name in ('session.failure','session.revoked','session.stop','session.stopped'):
                ready=False
            if name in ('resource.inspect','resource.reload'):
                busy=True
            if name in ('resource.inspected','resource.reloaded','resource.failed'):
                busy=False
            if name=='resource.reloaded':
                require(body['generation']>=generations.get(body['resource'],0),'Stale reload')
                generations[body['resource']]=body['generation']
            if enabled and 'message' in body:
                require(safe(body['message']),'Unsafe base message')
            projected[sender]+=1
            base.append(dict(m,seq=projected[sender]))
            continue
        require(ready,'Not ready')
        if name=='logs.subscribe':
            require(not busy,'Concurrent request')
            if sender=='cli':
                require(pending is None,'Already pending')
                pending=body
            else:
                require(pending is not None,'Unexpected ack')
                if body['accepted']:
                    active=pending if pending['resources'] else None
                    compatible=False
                pending=None
        elif name=='runtime.compatibility':
            require(active and not compatible and body['contract']=='1.0.0' and
                    body['fingerprint']==FP and body['runtime'].startswith('1.'),'Compatibility mismatch')
            compatible=True
        else:
            require(active and compatible and body['resource'] in active['resources'],'Unsubscribed')
            resource=body['resource']
            require(body['generation']>=generations.get(resource,0),'Retired generation')
            if name!='resource.error':
                generations[resource]=body['generation']+int(name=='resource.stopped')
            if name=='resource.log':
                levels=LEVEL['enum']
                require(levels.index(body['level'])>=levels.index(active['minimum']),'Level')
    require(pending is None and (not ready or not active or compatible),'Missing ack or compatibility')
    return consent.exchange(base)


def fixture():
    records=[]
    seq={'cli':0,'runtime':0}
    def send(sender,name,**body):
        seq[sender]+=1
        records.append(dict(sender=sender,frame=dict(v=2,method=name,session='1'*32,seq=seq[sender],body=body)))
    reload=next(c for c in read(ROOT/'fixtures/consent.json') if c['id']=='reload')['messages']
    def project(frames):
        for m in frames:
            send('cli' if m['method'] in consent.REQUESTS else 'runtime',m['method'],**m['body'])
    project(reload[:3])
    resource='demo.hello'
    src=dict(resource=resource,generation=1)
    send('cli','logs.subscribe',minimum='info',resources=[resource])
    send('runtime','logs.subscribe',accepted=True)
    send('runtime','runtime.compatibility',runtime='1.0.0',contract='1.0.0',fingerprint=FP,
         engine='fixture',role='standalone',features=['core'])
    send('runtime','resource.started',**src,checksum='d'*64)
    send('runtime','resource.log',**src,level='info',message='Ready',dropped=0)
    for code in ['callback_error','error','dependency_failed']:
        dep=code=='dependency_failed'
        send('runtime','resource.error',**src,code=code,message='Dependency failed' if dep else 'Lua error',
             dependency='demo.provider' if dep else 'none',stack=[] if dep else [dict(file='client/main.lua',line=7)])
    project(reload[3:])
    send('runtime','resource.stopped',resource=resource,generation=2,state='stopped')
    send('cli','logs.subscribe',minimum='info',resources=[])
    send('runtime','logs.subscribe',accepted=True)
    send('cli','session.stop')
    send('runtime','session.stopped')
    return records


def clarifications():
    """Executable IPC 2 clarification transcripts validated against closed base and sidecar rules."""
    session='2'*32
    lock1,lock2,lock3='a'*64,'b'*64,'c'*64
    old_sum,bad_sum,good_sum='d'*64,'e'*64,'f'*64
    pkg=dict(resource='demo.hello',capabilities=['commands','log','resources'])
    def build(case_id,mode,expected,steps):
        seq={'cli':0,'runtime':0}
        records=[]
        for sender,name,body in steps:
            seq[sender]+=1
            records.append(dict(sender=sender,frame=dict(v=2,session=session,seq=seq[sender],method=name,body=body)))
        return dict(id=case_id,mode=mode,result=expected,records=records)
    hello=('cli','session.hello',dict(versions=[2,1],contract='1.0.0',lock=lock1))
    pending=('runtime','session.pending',dict(deadlineMs=120000,packages=[pkg]))
    ready=('runtime','session.ready',dict(selected=2,contract='1.0.0',lock=lock1))
    stop_req=('cli','session.stop',{})
    stop_ack=('runtime','session.stopped',{})
    return [
        build('disabled_after_pending','base','closed',[
            hello,pending,('runtime','session.denied',dict(reason='disabled')),
        ]),
        build('disabled_immediate','base','closed',[
            hello,('runtime','session.denied',dict(reason='disabled')),
        ]),
        build('disabled_enabled_then_approved','base','closed',[
            hello,pending,ready,stop_req,stop_ack,
        ]),
        build('pending_lock_changed','base','closed',[
            hello,pending,('runtime','session.failure',dict(code='wrong_experience',message='Lock changed during approval')),
        ]),
        build('pending_operator_invalid','base','closed',[
            hello,('runtime','session.denied',dict(reason='operator')),
        ]),
        build('inspect_never_started','base','closed',[
            hello,ready,
            ('cli','resource.inspect',dict(resource='demo.broken')),
            ('runtime','resource.failed',dict(code='reload_failed',message='Startup failed')),
            ('cli','resource.inspect',dict(resource='demo.hello')),
            ('runtime','resource.inspected',dict(resource='demo.hello',generation=1,checksum=old_sum)),
            stop_req,stop_ack,
        ]),
        dict(build('open_install_confirm','base','closed',[
            hello,ready,
            ('cli','resource.inspect',dict(resource='demo.hello')),
            ('runtime','resource.inspected',dict(resource='demo.hello',generation=1,checksum=old_sum)),
            ('cli','resource.reload',dict(resource='demo.hello',generation=1,checksum=good_sum,lock=lock3)),
            ('runtime','resource.reloaded',dict(resource='demo.hello',generation=2,checksum=good_sum)),
            stop_req,stop_ack,
        ]),setup=dict(guard='connected CLI',journal='active',diskLock=lock3,otherReader='busy'),
             after=dict(journal='committed',diskLock=lock3)),
        build('rollback_prestop_recover','base','closed',[
            hello,ready,
            ('cli','resource.inspect',dict(resource='demo.hello')),
            ('runtime','resource.inspected',dict(resource='demo.hello',generation=1,checksum=old_sum)),
            ('cli','resource.reload',dict(resource='demo.hello',generation=1,checksum=bad_sum,lock=lock2)),
            ('runtime','resource.failed',dict(code='integrity',message='Lock checksum mismatch')),
            ('cli','resource.inspect',dict(resource='demo.hello')),
            ('runtime','resource.inspected',dict(resource='demo.hello',generation=1,checksum=old_sum)),
            ('cli','resource.reload',dict(resource='demo.hello',generation=1,checksum=good_sum,lock=lock3)),
            ('runtime','resource.reloaded',dict(resource='demo.hello',generation=2,checksum=good_sum)),
            stop_req,stop_ack,
        ]),
        build('rollback_restart_recover','base','closed',[
            hello,ready,
            ('cli','resource.inspect',dict(resource='demo.hello')),
            ('runtime','resource.inspected',dict(resource='demo.hello',generation=1,checksum=old_sum)),
            ('cli','resource.reload',dict(resource='demo.hello',generation=1,checksum=bad_sum,lock=lock2)),
            ('runtime','resource.failed',dict(code='reload_failed',message='Startup error rolled back')),
            ('cli','resource.inspect',dict(resource='demo.hello')),
            ('runtime','resource.inspected',dict(resource='demo.hello',generation=2,checksum=old_sum)),
            ('cli','resource.reload',dict(resource='demo.hello',generation=2,checksum=good_sum,lock=lock3)),
            ('runtime','resource.reloaded',dict(resource='demo.hello',generation=3,checksum=good_sum)),
            stop_req,stop_ack,
        ]),
        build('diagnostics_unnegotiated_base','base','closed',[
            hello,ready,
            ('cli','resource.inspect',dict(resource='demo.hello')),
            ('runtime','resource.inspected',dict(resource='demo.hello',generation=1,checksum=old_sum)),
            stop_req,stop_ack,
        ]),
        build('diagnostics_rollback_restart','diagnostics','closed',[
            hello,pending,ready,
            ('cli','logs.subscribe',dict(minimum='info',resources=['demo.hello'])),
            ('runtime','logs.subscribe',dict(accepted=True)),
            ('runtime','runtime.compatibility',dict(runtime='1.0.0',contract='1.0.0',fingerprint=FP,
                engine='fixture',role='standalone',features=['core'])),
            ('runtime','resource.started',dict(resource='demo.hello',generation=1,checksum=old_sum)),
            ('cli','resource.inspect',dict(resource='demo.hello')),
            ('runtime','resource.inspected',dict(resource='demo.hello',generation=1,checksum=old_sum)),
            ('cli','resource.reload',dict(resource='demo.hello',generation=1,checksum=bad_sum,lock=lock2)),
            ('runtime','resource.stopped',dict(resource='demo.hello',generation=1,state='stopped')),
            ('runtime','resource.error',dict(resource='demo.hello',generation=2,code='error',
                message='Lua error',dependency='none',stack=[dict(file='client/main.lua',line=4)])),
            ('runtime','resource.started',dict(resource='demo.hello',generation=2,checksum=old_sum)),
            ('runtime','resource.failed',dict(code='reload_failed',message='Lua error')),
            ('cli','resource.inspect',dict(resource='demo.hello')),
            ('runtime','resource.inspected',dict(resource='demo.hello',generation=2,checksum=old_sum)),
            ('cli','resource.reload',dict(resource='demo.hello',generation=2,checksum=good_sum,lock=lock3)),
            ('runtime','resource.reloaded',dict(resource='demo.hello',generation=3,checksum=good_sum)),
            ('cli','logs.subscribe',dict(minimum='info',resources=[])),
            ('runtime','logs.subscribe',dict(accepted=True)),
            stop_req,stop_ack,
        ]),
    ]


def verify_clarifications(cases=None):
    cases=clarifications() if cases is None else cases
    for case in cases:
        profiles=[PROFILE] if case['mode']=='diagnostics' else []
        require(exchange(case['records'],profiles,profiles)==case['result'],case['id'])
        if case['id']=='open_install_confirm':
            frames=[r['frame'] for r in case['records']]
            proposed=frames[4]['body']['lock']
            require(case['setup']==dict(guard='connected CLI',journal='active',diskLock=proposed,otherReader='busy')
                    and proposed!=frames[0]['body']['lock'] and frames[5]['method']=='resource.reloaded'
                    and case['after']==dict(journal='committed',diskLock=proposed),'Open installation drift')
        if case['mode']=='base':
            require(consent.exchange([r['frame'] for r in case['records']])==case['result'],case['id']+' base')
    return cases


if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    records=fixture()
    require(exchange(records,[PROFILE],[PROFILE])=='closed','diagnostics transcript')
    cases=verify_clarifications()
    for name,data in [('diagnostics.schema.json',wire.schema(RULES)),('diagnostics.exchange.json',records),
                      ('clarifications.exchange.json',cases)]:
        path=OUT/name
        expected=dump(data).encode()
        if args.check:
            require(path.read_bytes()==expected,'Diagnostic drift '+name)
        else:
            path.write_bytes(expected)
    print(PROFILE,'verified')

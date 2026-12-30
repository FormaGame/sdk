"""Reference transport state tests. The JSON is a test vector, never a wire envelope."""
import sys
import unittest
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
from contract import read
from probes import sources

API,BINDINGS,*_=sources()
FIX=read(ROOT/'integration/network08.json')
LIMIT=FIX['limits']
ROUTE=FIX['route']


def fits(payload,fields):
    types={'string':(str,), 'integer':(int,), 'number':(int,float), 'boolean':(bool,)}
    return type(payload)==dict and payload.keys()==fields.keys() and all(
        type(payload[k]) in types[t] for k,t in fields.items())


def admit(role,payload,options):
    if role not in BINDINGS['Network.Request']['environments']:
        return 'unsupported_environment'
    if not options.get('granted',True) or not options.get('sameInstance',True) or any(
            options.get(k,ROUTE[k])!=ROUTE[k] for k in ('topic','resource')):
        return 'permission_denied'
    if not options.get('connected',True):
        return 'disconnected'
    size=options.get('bytes',16)
    if size>LIMIT['bytes'] or not fits(payload,ROUTE['fields']):
        return 'invalid_payload'
    if options.get('bytesPerSecond',0)+size>LIMIT['bytesPerSecond'] or any(
            options.get(k,0)>=LIMIT[k] for k in ('messagesPerSecond','queued','pending')):
        return 'quota_exceeded'
    return 'ok'


class Peer:
    def __init__(self,connection):
        self.connection=connection
        self.pending={}
        self.completed=[]
        self.cache={}
        self.high=0
        self.commits=0
        self.replica={}

    def receive(self,connection,seq,now,allowed=True):
        if connection!=self.connection or not allowed:
            return None
        if seq<=self.high:
            cached=self.cache.get(seq)
            return cached[1] if cached and now<cached[0] else None
        self.high=seq
        self.commits+=1
        answer={'accepted':True}
        self.cache[seq]=(now+LIMIT['cacheMs'],answer)
        if len(self.cache)>LIMIT['cache']:
            self.cache.pop(next(iter(self.cache)))
        return answer

    def finish(self,connection,seq,now,data=None,reason=None):
        if connection==self.connection and seq in self.pending:
            end=self.pending.pop(seq)
            self.completed.append('timeout' if now>=end else reason or (
                'ok' if fits(data,ROUTE['reply']) else 'invalid_payload'))

    def close(self,now):
        for seq in list(self.pending):
            self.finish(self.connection,seq,now,reason='disconnected')
        self.connection=None
        self.replica.clear()
        self.cache.clear()

    def apply(self,connection,key,revision,value,visible=True):
        if connection==self.connection and visible and revision>self.replica.get(key,(0,None))[0]:
            self.replica[key]=(revision,value)


class Network08(unittest.TestCase):
    def test_loads(self):
        self.assertEqual(set(FIX['loads']),set(API['enums']['FormaMode']))
        for mode,loads in FIX['loads'].items():
            starts=[(role,category) for role,categories in loads.items() for category in categories]
            self.assertEqual(len(starts),len(set(starts)))
            self.assertEqual(sum(role in BINDINGS['State.Set']['environments'] and category=='shared'
                                 for role,category in starts),int(mode!='remote'))
            self.assertEqual(sum(category=='client' for _,category in starts),int(mode!='dedicated'))
            self.assertEqual(sum(category=='server' for _,category in starts),int(mode in ('listen','dedicated')))
            for role,categories in loads.items():
                self.assertEqual(categories,['shared','client' if role=='standalone' else role])

    def test_routes(self):
        self.assertEqual(API['types']['FormaNetworkContext'],{'sender?':'FormaPlayerId','requestId':'string'})
        self.assertEqual(set(API['enums']['FormaFieldKind']),{'integer','number','boolean','string'})
        for name,grant in [('On','network.receive'),('Send','network.client'),('Request','network.client'),
                           ('SendTo','network.server'),('Broadcast','network.server')]:
            b=BINDINGS['Network.'+name]
            self.assertEqual(b['requiredGrants'],[grant])
            self.assertEqual(b['limits']['perSecond'],LIMIT['messagesPerSecond'])
        for role,payload,opts,expected in FIX['cases']:
            self.assertEqual(admit(role,payload,opts),expected)
            if expected!='ok':
                self.assertIn(expected,BINDINGS['Network.Request']['errors'])

    def test_correlation(self):
        p=Peer('A')
        self.assertEqual(BINDINGS['Network.Request']['deadline'],'5000 ms')
        self.assertEqual(BINDINGS['Network.RequestClient']['deadline'],'30000 ms')
        p.pending={i:5000 for i in range(1,6)}
        reply=p.receive('A',1,0)
        self.assertEqual(p.receive('A',1,1),reply)
        self.assertIsNone(p.receive('A',1,2,False))
        self.assertIsNone(p.receive('A',1,30000))
        self.assertEqual(p.commits,1)
        p.finish('A',1,4999,reply)
        p.finish('A',1,5001,reply)
        p.finish('A',2,5000,reply)
        p.finish('A',3,1,{'accepted':1})
        p.finish('A',4,2,reason='cancelled')
        p.close(10)
        self.assertEqual(p.completed,['ok','timeout','invalid_payload','cancelled','disconnected'])
        self.assertFalse(p.pending or p.cache)
        q=Peer('B')
        self.assertIsNone(q.receive('A',1,1))
        for i in range(1,1026):
            q.receive('B',i,1)
        self.assertEqual(len(q.cache),1024)
        self.assertIsNone(q.receive('B',1,2))

    def test_replication(self):
        p=Peer('join')
        p.apply('join','score',8,42)
        p.apply('join','score',9,None)
        p.apply('join','score',8,42)
        p.apply('join','secret',1,42,False)
        self.assertEqual(p.replica,{'score':(9,None)})
        p.close(0)
        self.assertFalse(p.replica)
        restored=Peer('rejoin')
        restored.apply('join','score',99,100)
        restored.apply('rejoin','score',10,11)
        self.assertEqual(restored.replica,{'score':(10,11)})
        self.assertIn('conflict',BINDINGS['State.Delete']['errors'])

"""Executable reference cases for 06/07. No engine or integration credit."""
import hashlib
import sys
import unittest
from pathlib import Path

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
import probes
import feedback

API,BINDINGS,_,_,REGISTRY,_,_,OWNERS=probes.sources()


def reload_transaction(owner='peer',generation=3,lock='new',validated='new',checksum='B',
                       valid=True,starts=True,interrupted=False):
    # Tuple of result, committed disk, running checksum, generation. This models
    # the instant after CLI confirmation or journal recovery and reconciliation.
    if owner!='peer' or interrupted:
        return 'busy','old','A',3
    if generation!=3 or lock!='new' or validated!=lock:
        return 'stale','old','A',3
    if checksum!='B' or not valid:
        return 'integrity','old','A',3
    if not starts:
        return 'reload_failed','old','A',5
    return 'resource.reloaded',lock,checksum,4


def publish(queues,counts,depth):
    if depth>=16:
        return 'recursion_limit'
    after=[q+n for q,n in zip(queues,counts)]
    if max(after,default=0)>64:
        return 'quota_exceeded'
    queues[:]=after
    return sum(counts)


def register(exports,name,occupied):
    if name in exports:
        return 'duplicate_registration'
    if len(exports)+occupied>=256:
        return 'quota_exceeded'
    exports.add(name)
    return 'ok'


def compatible(edge,running,export,match):
    if not edge:
        return 'dependency_failed'
    if not running or not export:
        return 'missing_export'
    return match


def transition(state,phase,revision):
    edges={'lobby':'running','running':'finished','finished':'lobby'}
    if phase not in edges or revision<1:
        return 'invalid_arguments'
    if revision!=state[1] or phase!=edges[state[0]]:
        return 'conflict'
    state[:]=[phase,revision+1]
    return 'game.changed'


def config(old,new,valid=True,starts=True):
    if not valid:
        return []
    if not starts:
        return ['retire:1','discard:2','restore:3']
    keys=sorted(k for k in old.keys()|new.keys() if old.get(k)!=new.get(k))
    callbacks=[('Config.OnReload',2,keys)] if keys else []
    return ['retire:1','start:2','commit:2',*callbacks,'resource.reloaded']


def rollback_notice(subscribers,live):
    # Fresh registrations only. Sanitize before enqueue, check again at delivery.
    target=REGISTRY['forma.events.resource.failed']
    grants=set(target['operations']['NativeEvents.Subscribe']['grants'])
    payload={'resource':'demo.catalog','code':'reload_failed'}
    return [(name,payload.copy()) for name,s in subscribers.items()
            if live.get(name)==s['generation'] and s['direct']==payload['resource']
            and s['scope']==('standalone','main') and grants<=s['grants']
            and s['watched']==payload['resource']]


class Replacement:
    def __init__(self):
        self.owner=None
        self.errors=0

    def offer(self,name,version):
        if self.owner or (name,version)!=('demo.move','1.0.0'):
            return 'conflict'
        self.owner=name
        self.errors=0
        return 'ok'

    def plan(self,decision):
        if not self.owner:
            return 'native'
        if decision in ('pass','patch','cancel'):
            self.errors=0
            return 'native' if decision=='pass' else decision
        self.errors+=1
        if self.errors==3:
            self.owner=None
        return 'abort'


class Decisions(unittest.TestCase):
    def test_s5(self):
        self.assertEqual(reload_transaction(),('resource.reloaded','new','B',4))
        for code,variants in [('busy',[dict(owner='other'),dict(interrupted=True)]),
                              ('stale',[dict(generation=2),dict(lock='other'),dict(validated='other')]),
                              ('integrity',[dict(checksum='A'),dict(valid=False)])]:
            self.assertIn(code,feedback.wire.CODE['enum'])
            for args in variants:
                self.assertEqual(reload_transaction(**args),(code,'old','A',3))
        self.assertEqual(reload_transaction(starts=False),('reload_failed','old','A',5))
        cases=feedback.verify_clarifications()
        case=next(c for c in cases if c['id']=='open_install_confirm')
        case['setup']['diskLock']='f'*64
        with self.assertRaises(SystemExit):
            feedback.verify_clarifications([case])

    def test_s6(self):
        queues=[62,64]
        for depth,code in [(16,'recursion_limit'),(15,'quota_exceeded')]:
            self.assertEqual(publish(queues,[2,1],depth),code)
            self.assertIn(code,BINDINGS['Events.Publish']['errors'])
            self.assertEqual(queues,[62,64])
        self.assertEqual(publish(queues,[2,0],15),2)
        self.assertEqual(queues,[64,64])

    def test_s7_s8(self):
        names=set()
        self.assertEqual(register(names,'quote',255),'ok')
        for key,code in [('quote','duplicate_registration'),('other','quota_exceeded')]:
            self.assertEqual(register(names,key,255),code)
            self.assertIn(code,BINDINGS['Exports.RegisterVersioned']['errors'])
        self.assertEqual(names,{'quote'})
        self.assertEqual(compatible(False,False,True,True),'dependency_failed')
        self.assertEqual(compatible(True,False,True,True),'missing_export')
        self.assertIs(compatible(True,True,True,False),False)
        self.assertIn('missing_export',BINDINGS['Exports.CheckCompatibility']['errors'])

    def test_s9(self):
        self.assertIn('"running"',BINDINGS['Game.SetPhase']['example'])
        state=['lobby',1]
        for name,revision,code in [('playing',1,'invalid_arguments'),('finished',1,'conflict'),('running',2,'conflict')]:
            self.assertEqual(transition(state,name,revision),code)
            self.assertEqual(state,['lobby',1])
        for i,name in enumerate(['running','finished','lobby'],1):
            self.assertEqual(transition(state,name,i),'game.changed')
        self.assertEqual(state,['lobby',4])

    def test_s10(self):
        self.assertEqual('0.0.0+'+hashlib.sha256(b'abc').hexdigest()[:12],'0.0.0+ba7816bf8f01')
        self.assertIn('0.0.0+',BINDINGS['Experience.GetInfo']['behaviour'])

    def test_s11(self):
        self.assertEqual(config({'b':1},{'a':2}),['retire:1','start:2','commit:2',
                         ('Config.OnReload',2,['a','b']),'resource.reloaded'])
        self.assertEqual(config({},{}),['retire:1','start:2','commit:2','resource.reloaded'])
        self.assertEqual(config({},{},False),[])
        self.assertEqual(config({},{'x':1},starts=False),['retire:1','discard:2','restore:3'])

    def test_s12(self):
        receiver=dict(generation=3,direct='demo.catalog',scope=('standalone','main'),
                      grants={'native.observe','resources'},watched='demo.catalog')
        subscribers={'demo.shop':receiver,'retired':dict(receiver,generation=1),
                     'other':dict(receiver,direct='none'),'revoked':dict(receiver,grants={'resources'}),
                     'remote':dict(receiver,scope=('client','main'))}
        live=dict.fromkeys(subscribers,3)
        notices=rollback_notice(subscribers,live)
        self.assertEqual(notices,[('demo.shop',{'resource':'demo.catalog','code':'reload_failed'})])
        self.assertTrue(probes.event_payload(REGISTRY['forma.events.resource.failed']['fields'],notices[0][1]))
        live.clear()
        self.assertEqual(rollback_notice(subscribers,live),[])

    def test_s13(self):
        hook=Replacement()
        self.assertEqual(hook.offer('other','1.0.0'),'conflict')
        self.assertEqual(hook.offer('demo.move','1.0.1'),'conflict')
        self.assertEqual(hook.offer('demo.move','1.0.0'),'ok')
        self.assertEqual(hook.offer('demo.move','1.0.0'),'conflict')
        self.assertEqual([hook.plan(v) for v in ['error','error','patch','error','timeout','bad','patch']],
                         ['abort','abort','patch','abort','abort','abort','native'])
        self.assertEqual(hook.offer('demo.move','1.0.0'),'ok')
        self.assertEqual(hook.plan('pass'),'native')

    def test_s15(self):
        ordered=sorted((OWNERS[k],k) for k,v in BINDINGS.items() if v['execution']=='async')
        self.assertEqual(ordered[0],('WP-04','Player.Possess'))
        for k,kind in [('Player.Possess','FormaTaskHandle'),('Tasks.Defer','FormaSubscriptionHandle')]:
            self.assertEqual(API['types'][BINDINGS[k]['returns']]['data?'],kind)
        self.assertEqual(BINDINGS['Tasks.Cancel']['parameters'][0]['type'],'FormaTaskHandle')

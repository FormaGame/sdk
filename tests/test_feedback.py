from pathlib import Path
import sys
import unittest
import copy

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
import feedback as f
from contract import read


class FeedbackTests(unittest.TestCase):
    def setUp(self):
        self.records=f.fixture()
        self.profile=[f.PROFILE]

    def exchange(self,records):
        return f.exchange(records,self.profile,self.profile)

    def test_selected(self):
        self.assertEqual(self.exchange(self.records),'closed')
        self.assertEqual(self.records,read(f.OUT/'diagnostics.exchange.json'))
        self.assertEqual(f.wire.schema(f.RULES),read(f.OUT/'diagnostics.schema.json'))
        for cli,runtime in [([],[]),([],self.profile),(self.profile,[]),(['diagnostics.v1.1'],self.profile)]:
            with self.assertRaises(SystemExit):
                f.exchange(self.records,cli,runtime)
        self.assertFalse(f.negotiate(self.profile,self.profile,1))
        base=[x for x in self.records if x['frame']['method'] in f.consent.RULES]
        seq={'cli':0,'runtime':0}
        for r in base:
            seq[r['sender']]+=1
            r['frame']['seq']=seq[r['sender']]
        self.assertEqual(f.exchange(base),'closed')

    def test_invalid(self):
        for name,change in [('logs.subscribe',{'resources':['demo.a','demo.a']}),
                            ('logs.subscribe',{'minimum':'error'}),
                            ('logs.subscribe',{'resources':['demo.other']}),
                            ('runtime.compatibility',{'fingerprint':'0'*64}),
                            ('runtime.compatibility',{'features':['core','core']}),
                            ('resource.log',{'message':'x'*513}),
                            ('resource.log',{'unknown':True}),
                            ('resource.error',{'stack':[]}),
                            ('resource.error',{'stack':[dict(file='../outside.lua',line=7)]}),
                            ('resource.error',{'stack':[dict(file='client/main.lua',line=0)]}),
                            ('resource.stopped',{'generation':1})]:
            data=copy.deepcopy(self.records)
            next(r['frame'] for r in data if r['frame']['method']==name)['body'].update(change)
            with self.subTest(name=name,change=change), self.assertRaises(SystemExit):
                self.exchange(data)

    def test_direction_privacy_and_size(self):
        log=next(r['frame'] for r in self.records if r['frame']['method']=='resource.log')
        for text in ['password=hunter','/private/dir','C:\\Users','Bearer abc','x\n','x@host','a'*64]:
            log['body']['message']=text
            with self.assertRaises(SystemExit):
                self.exchange(self.records)
        log['body']['message']='Ready'
        packet=f.wire.frame(log)
        for bad,sender in [(packet,'cli'),(packet[:-1],'runtime'),(packet+packet,'runtime')]:
            with self.assertRaises(SystemExit):
                f.decode(bad,sender,True)
        log['seq']+=1
        with self.assertRaises(SystemExit):
            self.exchange(self.records)

    def test_backpressure(self):
        q=f.LogQueue()
        for i in range(200):
            q.append(dict(resource='demo.hello',level='info',message=str(i),dropped=0,generation=1))
        self.assertEqual(len(q.queue),128)
        first=q.pop()
        self.assertEqual(first['message'],'72')
        self.assertEqual(first['dropped'],72)
        self.assertEqual(q.pop()['dropped'],0)
        for i in range(128):
            q.append(dict(first,message='🦊'*512,dropped=0))
        self.assertLessEqual(q.size,65536)
        self.assertGreater(q.pop()['dropped'],0)

    def test_clarification_fixtures(self):
        cases=f.verify_clarifications()
        self.assertEqual(cases,read(f.OUT/'clarifications.exchange.json'))
        by_id={c['id']:c for c in cases}
        self.assertTrue({'disabled_after_pending','disabled_immediate','disabled_enabled_then_approved',
                         'pending_lock_changed','pending_operator_invalid','inspect_never_started',
                         'rollback_prestop_recover','rollback_restart_recover',
                         'diagnostics_unnegotiated_base','diagnostics_rollback_restart'}<=set(by_id))
        # Generation 0 is forbidden in IPC 2 resource.inspected (never-started resources must return resource.failed).
        zero_gen=copy.deepcopy(by_id['inspect_never_started']['records'])
        zero_gen[5]['frame']['body']['generation']=0
        with self.assertRaises(SystemExit):
            f.exchange(zero_gen,[],[])
        # Reloading after resource.failed without a fresh resource.inspect must be rejected.
        skip_inspect=copy.deepcopy(by_id['rollback_restart_recover']['records'])
        del skip_inspect[6:8]
        seq={'cli':0,'runtime':0}
        for r in skip_inspect:
            seq[r['sender']]+=1
            r['frame']['seq']=seq[r['sender']]
        with self.assertRaises(SystemExit):
            f.exchange(skip_inspect,[],[])
        # Diagnostics frames are forbidden when diagnostics.v2.1 was not mutually negotiated.
        with self.assertRaises(SystemExit):
            f.exchange(by_id['diagnostics_rollback_restart']['records'],[],[])

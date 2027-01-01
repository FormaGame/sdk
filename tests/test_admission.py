"""S28–S35 executable contract checks, independent of a running game or provider."""
from copy import deepcopy
from pathlib import Path
import subprocess
import sys
import unittest

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
import admission as a
import server_delivery as delivery
import server as sdk
import server_fixtures as fx
from server import EXAMPLES as F, package, schema as s
from server_runtime import Control

PLAYER=fx.PLAYER
OWNER=('demo.policy',1)
A=dict(mode='anyone',whitelist=[],priority=[],reserved=0,queue=4,maintenance=False,
       graceSeconds=10,decisionSeconds=60,priorityResource=OWNER[0])
DOC=dict(admission=A,maxPlayers=1)
WIRE=sdk.read(F/'admission.json')
try:
    sdk.toml(b'')
    TOML=True
except SystemExit:
    TOML=False


class Admission(unittest.TestCase):
    def setUp(self):
        self.outputs=[]
        self.ledger=a.Ledger('private',None,1,lambda b:not self.outputs.append(b),initialize=True)
        self.seats=a.Seats(DOC)
        self.admin=a.Administration(self.seats,self.ledger,s.ADMISSION_OPS,lambda audit:True)

    def mutate(self,method,**kw):
        body=dict(generation=self.admin.generation,reason='review')
        body.update(kw)
        return self.admin.mutate(method,body,'manager:local',s.ADMISSION_OPS,
                                 '%032x'%(self.admin.generation+1),1000+self.admin.generation)

    def test_s28_restart_expiration_unban(self):
        self.mutate('bans.add',player=PLAYER,durationSeconds=10)
        recovered=a.Ledger('private',self.outputs[-1],10999,lambda b:True)
        self.assertIn(PLAYER,a.active(recovered.doc,'private',10999))
        self.assertNotIn(PLAYER,a.active(recovered.doc,'private',11000))
        self.mutate('bans.add',player=PLAYER,durationSeconds=0)
        self.assertIn(PLAYER,a.active(self.ledger.doc,'private',10**12))
        self.mutate('bans.remove',player=PLAYER)
        self.assertFalse(a.active(self.ledger.doc,'private',1200))
        self.assertEqual(len(self.ledger.doc['records']),3)
        with self.assertRaisesRegex(SystemExit,'not_found'):
            self.mutate('bans.remove',player=PLAYER)

    def test_s28_corrupt_and_atomic(self):
        self.mutate('bans.add',player=PLAYER,durationSeconds=0)
        doc=self.ledger.doc
        row=doc['records'][0]
        for bad in [None,b'',b'{"version":1,"version":1}',package.encode(dict(doc,profile='other')),
                    package.encode(dict(doc,generation=2,records=[row,row])),
                    package.encode(dict(doc,records=[dict(row,untilMs=5)])),
                    package.encode(dict(doc,records=[dict(row,by='')]))]:
            with self.assertRaises((SystemExit,ValueError)):
                a.Ledger('private',bad,1200,None)
        with self.assertRaisesRegex(SystemExit,'conflict'):
            self.ledger.append(0,row,1000)
        self.ledger.persist=lambda data:False
        with self.assertRaisesRegex(SystemExit,'unavailable'):
            self.mutate('bans.remove',player=PLAYER)
        self.assertEqual(self.ledger.doc,doc)
        self.assertEqual(self.admin.generation,1)

    def test_s28_simultaneous_admins(self):
        from concurrent.futures import ThreadPoolExecutor
        def submit(i):
            try:
                self.admin.mutate('bans.add',dict(player=PLAYER,reason='review',durationSeconds=1,generation=0),
                                  'operator:local',s.ADMISSION_OPS,'%032x'%i,1000)
            except SystemExit as error:
                return str(error)
            return 'ok'
        with ThreadPoolExecutor(2) as pool:
            self.assertEqual(sorted(pool.map(submit,[1,2])),['conflict','ok'])
        self.assertEqual(len(self.outputs),1)

    def test_s29_access_atomicity(self):
        self.assertEqual(len(s.BASE_METHODS),13)
        self.assertEqual(set(s.ADMISSION_OPS),{x['request']['method'] for x in WIRE['independent']})
        with self.assertRaisesRegex(SystemExit,'unauthorized'):
            self.admin.mutate('bans.add',{},'manager:user',set(),'1'*32,1)
        self.admin.audit=lambda _:False
        with self.assertRaisesRegex(SystemExit,'internal'):
            self.mutate('admission.maintenance',enabled=True)
        self.assertFalse(self.seats.a['maintenance'])
        self.admin.audit=lambda _:True
        self.mutate('priority.add',player=PLAYER)
        with self.assertRaisesRegex(SystemExit,'conflict'):
            self.mutate('admission.reserved',generation=0,slots=1)
        self.mutate('admission.reserved',slots=1)
        with self.assertRaisesRegex(SystemExit,'conflict'):
            self.mutate('priority.remove',player=PLAYER)
        self.mutate('admission.reserved',slots=0)
        self.mutate('priority.remove',player=PLAYER)
        self.seats.a['mode']='whitelist'
        self.mutate('whitelist.add',player=PLAYER)
        self.seats.held[PLAYER]=123
        self.mutate('whitelist.remove',player=PLAYER)
        self.assertFalse(self.seats.held)
        self.seats.queue[PLAYER]=dict(ticket='1'*32)
        with self.assertRaisesRegex(SystemExit,'not_found'):
            self.mutate('admission.remove',ticket='2'*32,player=PLAYER)
        self.mutate('admission.remove',ticket='1'*32,player=PLAYER)
        self.assertFalse(self.seats.queue)

    def test_s29_wire(self):
        base=fx.vectors()
        hello=base['exchanges'][0]
        ext=WIRE['hello']
        def opened(h):
            c=Control(base['discovery'],True,s.OPS)
            c.request(h['request'],0)
            c.response(h['response'],1)
            return c
        with self.assertRaisesRegex(SystemExit,'unsupported'):
            opened(dict(hello,response=ext['response']))
        with self.assertRaisesRegex(SystemExit,'unsupported'):
            opened(hello).request(WIRE['independent'][0]['request'],2)
        for pair in WIRE['independent']:
            c=opened(ext)
            c.request(pair['request'],2)
            self.assertEqual(c.response(pair['response'],3),'ok')
            broken=deepcopy(pair)
            broken['response']['body']['generation']=1
            if 'offset' in pair['request']['body'] or 'reason' in pair['request']['body']:
                c=opened(ext)
                c.request(pair['request'],2)
                with self.assertRaisesRegex(SystemExit,'conflict'):
                    c.response(broken['response'],3)
            with self.assertRaises(SystemExit):
                opened(ext).request(dict(pair['request'],body=dict(pair['request']['body'],token='bad')),2)
        for pair in WIRE['invalid']:
            with self.assertRaises(SystemExit):
                s.validate(s.SCHEMAS['control'],pair['response'])

    @unittest.skipUnless(TOML,'requires tomli or Python 3.11')
    def test_s30_fail_closed(self):
        config=sdk.toml((F/'verified/server.toml').read_bytes())
        registry=sdk.read(F/'providers.json')
        self.assertEqual(a.identity(config,registry,'example'),'verified')
        for pin,available in [(None,True),('different',True),('example',False)]:
            with self.assertRaises(SystemExit):
                a.identity(config,registry,pin,available)
        with self.assertRaises(SystemExit):
            sdk.check_config(sdk.toml((F/'invalid-identity.toml').read_bytes()))
        local=sdk.toml((F/'greybox/server.toml').read_bytes())
        self.assertEqual(a.identity(local,registry),'development')
        self.assertEqual(a.identity(local,registry,'example'),'verified')
        with self.assertRaises(SystemExit):
            a.identity(dict(local,identity=dict(mode='development')),registry,'example')
        with self.assertRaises(SystemExit):
            a.identity(dict(local,visibility='public'),registry)
        with self.assertRaises(SystemExit):
            a.identity(dict(config,identity=dict(mode='development')),registry)
        for k,v in [('issuer','http://example.org'),('secret','value'),('audience','')]:
            bad=deepcopy(registry)
            bad['providers']['example'][k]=v
            with self.assertRaises(SystemExit):
                a.identity(config,bad,'example')

    def test_s31_bounded_progress_and_owner(self):
        d=a.Decision('r',OWNER,0,dict(A,decisionSeconds=120))
        d.apply('Defer','r',OWNER,1,message='check',seconds=120)
        for fraction in [True,-1,1.1,float('nan')]:
            with self.assertRaises(SystemExit):
                d.apply('SetProgress','r',OWNER,5,message='check',fraction=fraction)
        with self.assertRaises(SystemExit):
            d.apply('SetProgress','r',OWNER,5,message='x'*201,fraction=0)
        with self.assertRaisesRegex(SystemExit,'permission_denied'):
            d.apply('Decide','r',(OWNER[0],2),6,allow=True)
        self.assertEqual(d.apply('Decide','r',OWNER,119999,allow=True,priority=100),(True,100))

    def test_s31_deferral(self):
        for seconds in (None,5,60):
            d=a.Decision('request',OWNER,100,A)
            d.apply('Defer','request',OWNER,101,message='Checking',seconds=seconds)
            with self.assertRaisesRegex(SystemExit,'conflict'):
                d.apply('Defer','request',OWNER,102,message='again')
            d.apply('SetProgress','request',OWNER,103,message='checking',fraction=0.5)
            with self.assertRaisesRegex(SystemExit,'conflict'):
                d.apply('Decide','request',OWNER,100+1000*(seconds or 5),allow=True)
        for seconds in [True,0,4,61,121,1.5]:
            with self.assertRaises(SystemExit):
                a.Decision('r',OWNER,0,A).apply('Defer','r',OWNER,1,message='test',seconds=seconds)
        d=a.Decision('r',OWNER,0,A)
        d.apply('Defer','r',OWNER,1,message='test',seconds=60)
        self.assertEqual(d.apply('Decide','r',OWNER,5500,allow=True),(True,0))
        with self.assertRaises(SystemExit):
            d.apply('Decide','r',OWNER,5501,allow=False)
        for fault in ['lost','restart','error','revoke','stop','travel']:
            d=a.Decision('r',OWNER,0,A)
            d.cancel()
            with self.assertRaises(SystemExit,msg=fault):
                d.apply('Decide','r',OWNER,1,allow=True)

    def enter(self,p,n,now=0,**opts):
        return self.seats.request(p,'%032x'%n,now,**dict(dict(verified=True,approved=True),**opts))

    def test_s32_reconnect(self):
        seats=self.seats
        seats.live.add(PLAYER)
        seats.disconnect(PLAYER,'lost',0,True)
        self.assertEqual(self.enter('other',1),'queued')
        with self.assertRaises(SystemExit):
            self.enter(PLAYER,2,verified=False)
        self.assertEqual(self.enter(PLAYER,2),'entering')
        self.assertFalse(seats.held)
        with self.assertRaisesRegex(SystemExit,'already_connected'):
            self.enter(PLAYER,3)
        seats.remove(PLAYER)
        for cause,verified in [('kick',True),('left',True),('lost',False),('ban',True)]:
            seats.live.add(PLAYER)
            seats.disconnect(PLAYER,cause,0,verified)
            self.assertFalse(seats.held)
        seats.live.add(PLAYER)
        seats.disconnect(PLAYER,'timeout',0,True)
        seats.expire(10000)
        self.assertFalse(seats.held)
        self.assertFalse(seats.queue)
        seats.live.add(PLAYER)
        seats.disconnect(PLAYER,'lost',0,True)
        self.mutate('bans.add',player=PLAYER,durationSeconds=0)
        self.assertFalse(seats.held)
        with self.assertRaisesRegex(SystemExit,'not_admitted'):
            self.enter(PLAYER,4,approved=False)
        with self.assertRaisesRegex(SystemExit,'banned'):
            self.admin.enter(PLAYER,'7'*32,now=10001,utc=11000,verified=True,approved=True,score=100,owner=OWNER)
        self.assertFalse(a.Seats(DOC).held)
        disabled=a.Seats(dict(DOC,admission=dict(A,graceSeconds=0)))
        disabled.live.add(PLAYER)
        disabled.disconnect(PLAYER,'lost',0,True)
        self.assertFalse(disabled.held)

    def test_s33_priority(self):
        for score in (101,-101,False,0.5):
            with self.assertRaisesRegex(SystemExit,'invalid_arguments'):
                a.Decision('r',OWNER,0,A).apply('Decide','r',OWNER,1,allow=True,priority=score)
        rogue=('demo.other',1)
        with self.assertRaisesRegex(SystemExit,'permission_denied'):
            a.Decision('r',rogue,0,A).apply('Decide','r',rogue,1,allow=True,priority=1)
        self.seats.a.update(reserved=1,priority=[PLAYER])
        self.assertEqual(self.enter('one',2),'queued')
        self.assertEqual(self.enter('two',1),'queued')
        self.assertEqual(self.enter('three',3,1,owner=OWNER,score=100),'queued')
        self.assertEqual(self.seats.ranked(2),['three','two','one'])
        self.seats.revoke(OWNER)
        self.assertEqual(self.seats.ranked(3),['two','one','three'])
        self.assertEqual(self.enter(PLAYER,4,4),'entering')
        self.mutate('admission.maintenance',enabled=True)
        self.assertFalse(self.seats.queue)

    def test_s34_transfer(self):
        registry={'east':['gate'],'west':['dock']}
        for reg,dest,marker,authorized in [(None,'east','gate',True),(registry,'east','dock',True),
                                           (registry,'local','gate',True),(registry,'east','gate',False)]:
            with self.assertRaises(SystemExit):
                a.Transfer('local',dest,marker,reg,authorized)
        committed=a.Transfer('local','east','gate',registry,True)
        committed.finish(admitted=True,receipt='committed')
        with self.assertRaisesRegex(SystemExit,'already_committed'):
            committed.cancel()
        t=a.Transfer('local','east','gate',registry,True)
        t.finish(admitted=False,receipt='aborted')
        self.assertEqual(t.writer,'local')
        for receipt,expected in [('committed','west'),('aborted','local')]:
            t=a.Transfer('local','west','dock',registry,True)
            t.finish(admitted=True,receipt='unknown')
            self.assertIsNone(t.writer)
            t.recover(receipt)
            self.assertEqual(t.writer,expected)
            with self.assertRaises(SystemExit):
                t.recover('committed')

    def test_s35_independent_signer(self):
        row=sdk.read(F/'content.json')['packages'][0]
        statement=sdk.read(F/'publisher.json')
        key=delivery.FIXTURE
        owners={row['id']:dict(publisher=statement['publisher'],channel='engineering')}
        self.assertIsNone(delivery.publisher((F/'publisher.json').read_bytes(),(F/'publisher.sig').read_bytes(),
                             key,row,owners,'engineering',fixture=True))
        js="""const c=require('crypto'),k=c.generateKeyPairSync('ed25519');
        const pub=k.publicKey.export({format:'der',type:'spki'}).subarray(-32);
        const doc=JSON.parse(require('fs').readFileSync(0));
        doc.publisher=c.createHash('sha256').update(pub).digest('hex');
        const raw=Buffer.from(JSON.stringify(doc));
        console.log(pub.toString('base64'),raw.toString('base64'),c.sign(null,raw,k.privateKey).toString('base64'))"""
        import base64
        identities=set()
        for _ in range(2):
            key,data,sig=subprocess.check_output(['node','-e',js],input=package.encode(
                dict(statement,channel='production'))).decode().split()
            raw=base64.b64decode(data)
            signer=package.key_id(key)
            proof=package.encode(dict(schema=1,algorithm='Ed25519',key_id=signer,signature=sig))
            def check(candidate):
                return delivery.publisher(raw,proof,key,candidate,owners,'production')
            with self.assertRaises(SystemExit):
                check(row)
            owners[row['id']]=dict(publisher=signer,channel='production')
            identities.add(delivery.resolve_identity(PLAYER,True,check(row),True))
            for changed in [dict(id='demo.other'),dict(version='2.0.0'),dict(role='server'),dict(sha256='0'*64)]:
                with self.assertRaises(SystemExit):
                    check(dict(row,**changed))
        self.assertEqual(len(identities),2)
        for verified,scope,granted in [(False,signer,True),(True,None,True),(True,signer,False)]:
            with self.assertRaises(SystemExit):
                delivery.resolve_identity(PLAYER,verified,scope,granted)

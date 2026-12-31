"""08A reference semantics. No claimed native, identity provider or installer execution."""
import struct
import shutil
import sys
import tempfile
import unittest
from copy import deepcopy
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
import server as sdk
import server_delivery as delivery
import server_fixtures as samples
from server_runtime import Control, Lifecycle, Store, Replica, decode
from server import package, schema, EXAMPLES, FP

try:
    sdk.toml(b'')
    HAS_TOML=True
except SystemExit:
    HAS_TOML=False


class Server(unittest.TestCase):
    def rejects(self,code,fn,*args,**kwargs):
        with self.assertRaisesRegex(SystemExit,code):
            fn(*args,**kwargs)

    @unittest.skipUnless(HAS_TOML,'Server TOML needs Python 3.11+ or tomli')
    def test_profiles(self):
        samples.verify(EXAMPLES)
        self.assertEqual(sdk.profile(EXAMPLES/'greybox'),[])
        self.assertEqual(sdk.profile(EXAMPLES/'two-player'),['demo.echo'])
        reference=sdk.toml((EXAMPLES/'two-player/server.toml').read_bytes())
        for changes in [dict(token='no'),dict(port=0),dict(port=True),dict(maxPlayers=129),
                        dict(tickHz=0),dict(map='../private'),dict(experience='none'),
                        dict(logging=dict(level='verbose')),dict(visibility='friends'),
                        dict(storage=dict(mode='persistent',quotaMiB=0))]:
            self.rejects('.',sdk.check_config,dict(reference,**changes))
        with tempfile.TemporaryDirectory() as d:
            folder=Path(d).resolve()/'two-player'
            shutil.copytree(EXAMPLES/'two-player',folder)
            for name in ['experience/packages/echo/server/main.lua','experience/forma.lock','operator/network.json','operator/access.json','operator/security.json']:
                path=folder/name
                original=path.read_bytes()
                path.write_bytes(original+b' ')
                self.rejects('integrity',sdk.profile,folder)
                path.write_bytes(original)

    @unittest.skipUnless(HAS_TOML,'Server TOML needs Python 3.11+ or tomli')
    def test_admission(self):
        doc=sdk.toml((EXAMPLES/'two-player/server.toml').read_bytes())
        player=samples.PLAYER
        a=doc['admission']
        for visibility in ['public','private','unlisted']:
            doc['visibility']=visibility
            a.update(mode='whitelist',whitelist=[player],priority=[player],reserved=1,queue=1)
            sdk.check_config(doc)
            self.assertEqual(sdk.admission(doc,'stranger',0,0),'not_whitelisted')
            self.assertEqual(sdk.admission(doc,player,1,0),'admitted')
        a.update(mode='anyone',whitelist=[])
        self.assertEqual(sdk.admission(doc,'ordinary',1,0),'queued')
        self.assertEqual(sdk.admission(doc,'ordinary',1,1),'server_full')
        a['mode']='script'
        self.assertEqual(sdk.admission(doc,player,0,0),'not_admitted')
        self.assertEqual(sdk.admission(doc,player,0,0,True),'admitted')
        a['maintenance']=True
        self.assertEqual(sdk.admission(doc,player,0,0,True),'maintenance')

    def test_s16(self):
        raw=(EXAMPLES/'two-player/operator/network.json').read_bytes()
        table=sdk.route_table(raw,['demo.echo'])
        args=['demo.echo','toServer','echo','request',{'text':'hello'},{'network.client'},{'network.receive'}]
        sdk.route(table,*args)
        sdk.route(table,*args,reply=True)
        for index,value in [(0,'other.owner'),(1,'toClient'),(2,'unknown'),(3,'post'),(5,set()),(6,set())]:
            attempt=args.copy()
            attempt[index]=value
            self.rejects('permission_denied',sdk.route,table,*attempt)
        for payload in [{},{'text':0},{'text':'x','sender':'x'},{'text':'x','requestId':'x'},{'text':'x'*16384}]:
            self.rejects('invalid_payload',sdk.route,table,*args[:4],payload,*args[5:])
        for limit in [dict(count=20),dict(used=65535),dict(queued=64),dict(pending=8)]:
            self.rejects('quota_exceeded',sdk.route,table,*args,**limit)
        for bad in [raw.replace(b'"text"',b'"sender"'),raw.replace(b'"request"',b'"post"'),
                    raw.replace(b'"schema":1',b'"schema":2'),raw.replace(b'"schema":1',b'"schema":1,"schema":1')]:
            self.rejects('.',sdk.route_table,bad,['demo.echo'])
        self.rejects('Unknown route',sdk.route_table,raw,[])

    def test_s17(self):
        operator=sdk.read(EXAMPLES/'two-player/operator/security.json')
        local=deepcopy(operator)
        caps={'network.client','network.receive','log'}
        def grants(role,local=local,approved=True):
            return sdk.grants(role,'demo.echo',caps,caps,caps,operator,local,approved)
        self.assertEqual(grants('server'),{'network.receive'})
        self.assertEqual(grants('client'),{'log','network.client'})
        self.assertFalse(grants('client',None))
        self.assertFalse(grants('client',approved=False))
        local['deny']=['network.client']
        self.assertEqual(grants('client'),{'log'})
        operator['resources']['demo.echo']['deny']=['log']
        self.assertFalse(grants('client'))
        access=sdk.read(EXAMPLES/'two-player/operator/access.json')
        access['everyone']['allow']=['counter.add']
        self.assertTrue(sdk.permitted(access,samples.PLAYER,'counter.add'))
        access['players'][samples.PLAYER]=dict(allow=['counter.add'],deny=['counter.add'],roles=[])
        self.assertFalse(sdk.permitted(access,samples.PLAYER,'counter.add'))
        self.assertFalse(sdk.permitted(None,samples.PLAYER,'counter.add'))

    def test_s18_atomic(self):
        store=Store('session','demo.echo',1)
        owner=store.owner
        a=('resource','main','x')
        b=('global','','x')
        store.commit(owner,[(a,0,1),(b,0,2)])
        for change in [[(a,1,2),(b,0,3)],[(a,1,3),(a,1,4)],[(b,2,'x'*16000)],
                       [(('entity','e','x'),0,3)],[(('resource','main',str(i)),0,1) for i in range(65)]]:
            self.rejects('.',store.commit,owner,change)
            self.assertEqual(store.live,{a:(1,1),b:(2,2)})
            self.assertEqual(store.revision,2)
        self.rejects('permission_denied',store.commit,('session','other',1),[(a,1,4)])
        self.rejects('unsupported_environment',store.commit,owner,[(a,1,4)],role='client')
        self.rejects('permission_denied',store.commit,owner,[(a,1,4)],granted=False)
        store.commit(owner,[(a,1,None)])
        self.rejects('missing_key',store.commit,owner,[(a,1,None)])
        store.commit(owner,[(a,0,5)])
        self.rejects('conflict',store.commit,owner,[(a,1,4)])
        store.stop()
        self.assertFalse(store.live)
        self.rejects('resource_stopping',store.commit,owner,[(a,0,5)])
        self.rejects('permission_denied',Store('session','demo.echo',2).commit,owner,[(a,0,1)])

    def test_s18_deletion_barrier(self):
        store=Store('s','demo.echo',1)
        peer=Replica(store.owner,'line',store.join('line','p'))
        store.join('slow','q')
        for i in range(1100):
            key=('resource','main','k'+str(i))
            store.commit(store.owner,[(key,0,i)])
            peer.apply(peer.stream,store.revision,{key:store.live[key]})
            old=store.revision
            store.commit(store.owner,[(key,old,None)])
            peer.apply(peer.stream,store.revision,{key:None})
            store.ack('line',store.revision)
            self.assertFalse(peer.apply(peer.stream,old,{key:(old,i)}))
        self.assertFalse(peer.values or store.live or store.pending)
        self.assertNotIn('slow',store.peers)
        for i in range(16):
            store.commit(store.owner,[(('resource','main','n'+str(i*64+j)),0,j) for j in range(64)])
        self.rejects('quota_exceeded',store.commit,store.owner,[(key,0,1)])

    def test_s19(self):
        store=Store('s','demo.echo',1)
        store.join('a','alice')
        secret=('player','alice','p')
        public=('resource','main','x')
        store.commit(store.owner,[(secret,0,5),(('server','','s'),0,3),(public,0,9)])
        self.assertEqual(set(store.view('a')),{secret,public})
        self.assertEqual(set(store.join('b','bob')[1]),{public})
        self.assertFalse(store.join('c','other','second')[1])
        self.rejects('conflict',store.join,'duplicate','alice')
        store.leave('a')
        self.rejects('permission_denied',store.view,'a')
        self.rejects('unavailable',store.commit,store.owner,[(secret,0,5)])
        fresh=Replica(store.owner,'new',store.join('new','alice'))
        self.assertNotIn(secret,fresh.values)
        self.assertFalse(fresh.apply((store.owner,'a'),100,{secret:(100,5)}))
        store.commit(store.owner,[(secret,0,7)])
        self.assertEqual(store.view('new')[secret][1],7)
        self.assertNotIn(secret,store.view('b'))

    def test_lifecycle(self):
        for graph in [{'a':['a']},{'a':['b']},{'a':['b'],'b':['a']}]:
            self.rejects('dependency_failed',Lifecycle,graph)
        host=Lifecycle({'consumer':['provider'],'provider':[]})
        self.assertFalse(host.action('refresh'))
        self.rejects('dependency_failed',host.action,'start','consumer',fail='provider')
        self.assertFalse(host.owned)
        self.assertEqual(host.action('ensure','consumer'),[('start','provider'),('start','consumer')])
        self.assertFalse(host.action('start','consumer'))
        host.register('provider','echo')
        self.rejects('duplicate_registration',host.register,'provider','echo')
        previous=host.owned['provider']
        previous['tasks'].add(1)
        previous['events'].add(2)
        previous['state']['key']=3
        for args in [dict(connected=True),dict(change='map'),dict(change='cooked'),dict(fail='consumer'),dict(expected=0)]:
            self.rejects('.',host.action,'reload','provider',**args)
            self.assertIs(host.owned['provider'],previous)
            self.assertTrue(all(previous.values()))
        self.assertEqual(host.action('reload','provider'),[('stop','consumer'),('stop','provider'),
                                                         ('start','provider'),('start','consumer')])
        self.assertFalse(any(previous.values()))
        host.action('restart','provider')
        self.assertEqual(host.generation['consumer'],3)
        host.action('stop','provider')
        self.assertFalse(host.owned or host.action('stop','provider'))

    def test_control_frames(self):
        example=samples.vectors()
        query=example['exchanges'][0]['request']
        raw=package.encode(query)
        frame=struct.pack('<I',len(raw))+raw
        self.assertEqual(decode(frame),query)
        for malformed in (frame[:-1],frame+b' ',b'',b'x'*65541):
            self.rejects('invalid_request',decode,malformed)
        control=Control(example['discovery'],True,schema.OPS)
        control.request(query,0)
        self.assertEqual(control.expire(5000),'timeout')
        self.rejects('invalid_request',control.response,example['exchanges'][0]['response'],5001)
        control=Control(example['discovery'],True,schema.OPS)
        for i in (0,10):
            pair=example['exchanges'][i]
            control.request(pair['request'],0)
            control.response(pair['response'],1)
        self.rejects('busy',control.request,example['exchanges'][11]['request'],2)

    def test_management(self):
        vectors=samples.vectors()
        d=vectors['discovery']
        self.rejects('unauthorized',Control,d,False,schema.OPS)
        self.rejects('incompatible',Control,dict(d,fingerprint='0'*64),True,schema.OPS)
        hello,health=vectors['exchanges'][:2]
        session=Control(d,True,['health'])
        self.rejects('unauthorized',session.request,health['request'],0)
        session=Control(d,True,['health'])
        session.request(hello['request'],0)
        self.rejects('busy',session.request,health['request'],0)
        session.response(hello['response'],1)
        self.rejects('invalid_request',session.request,hello['request'],2)
        self.rejects('unsupported',session.request,dict(health['request'],method='console'),2)
        self.rejects('invalid_request',session.request,dict(health['request'],instance='0'*32),2)
        session.request(health['request'],2)
        self.rejects('timeout',session.response,health['response'],5002)
        self.rejects('invalid_request',session.response,health['response'],5003)
        self.assertTrue(session.closed)
        session=Control(d,True,['health'])
        session.request(hello['request'],0)
        session.response(hello['response'],1)
        self.rejects('unauthorized',session.request,vectors['exchanges'][5]['request'],5004)
        session=Control(d,True,schema.OPS)
        self.rejects('unsupported_version',session.request,dict(hello['request'],body=dict(
            hello['request']['body'],versions=[2])),0)
        session=Control(d,True,schema.OPS)
        session.request(hello['request'],0)
        self.rejects('invalid_request',session.response,dict(hello['response'],id=3),1)

    def test_s16_authority_to_client(self):
        table={'schema':1,'routes':{'demo.echo':{'toClient':{'notify':{
            'kind':'post','fields':{'amount':'integer'}}}}}}
        schema.validate(schema.NETWORK,table)
        args=[table,'demo.echo','toClient','notify','post',{'amount':1},{'network.server'},{'network.receive'}]
        sdk.route(*args)
        self.rejects('permission_denied',sdk.route,*args,reply=True)
        args[5]={'amount':True}
        self.rejects('invalid_payload',sdk.route,*args)

    def test_rollback_revocation(self):
        lifecycle=Lifecycle({'base':[],'child':['base']})
        lifecycle.action('start','child')
        before=lifecycle.owned['child']
        lifecycle.register('child','news')
        lifecycle.action('stop','base',connected=True)
        self.assertFalse(before['registrations'])
        lifecycle.action('ensure','child')
        self.assertEqual(lifecycle.generation,{'base':2,'child':2})
        self.assertFalse(lifecycle.owned['child']['registrations'])

    def test_control_negotiation(self):
        v=samples.vectors()
        hello=v['exchanges'][0]
        control=Control(v['discovery'],True,schema.OPS)
        self.rejects('incompatible',control.request,dict(hello['request'],
            body=dict(hello['request']['body'],fingerprint='0'*64)),1)
        for index,body in [(2,dict(ready=True,state='starting')),(3,dict(state='ready',capacity=1,players=2,maintenance=False)),
                           (6,dict(records=[dict(sequence=1,timeMs=0,level='warn',source='host',code='ready')],dropped=0))]:
            control=Control(v['discovery'],True,schema.OPS)
            control.request(hello['request'],1)
            control.response(hello['response'],2)
            pair=v['exchanges'][index]
            control.request(pair['request'],3)
            self.rejects('invalid_request',control.response,dict(pair['response'],body=body),4)

    def test_artifact(self):
        a,blob,_,_=samples.manifests()
        host=dict(a,**a['requirements'])
        self.assertEqual(delivery.artifact(a,blob,host),a['entrypoint'])
        for changed in [dict(architecture='arm64'),dict(freeBytes=1),dict(engine={}),dict(buildId='other')]:
            self.rejects('.',delivery.artifact,a,blob,dict(host,**changed))
        self.rejects('checksum',delivery.artifact,a,blob+b'x',host)
        self.rejects('.',delivery.artifact,dict(a,requiredFiles=[]),blob,host)
        self.rejects('.',delivery.artifact,dict(a,entrypoint='../bad'),blob,host)
        for kind in ('artifact','content'):
            raw=(EXAMPLES/(kind+'.json')).read_bytes()
            sig=(EXAMPLES/(kind+'.sig')).read_bytes()
            self.rejects('Wrong trust',delivery.signed,raw,sig,delivery.FIXTURE,kind)
            self.rejects('SDK signing',delivery.signed,raw+b' ',sig,delivery.FIXTURE,kind,fixture=True)

    @unittest.skipUnless(HAS_TOML,'Server TOML needs Python 3.11+ or tomli')
    def test_content(self):
        _,_,doc,blob=samples.manifests()
        row=doc['packages'][0]
        key=row['sha256']
        context=dict(doc,admitted=True,origins=[samples.ORIGIN],offline=False,quota=len(blob))
        authorized={'demo.echo':set(samples.GRANTS)}
        self.assertEqual(delivery.join(doc,context,{key:b'corrupt'},{key:blob},authorized,1),['demo.echo'])
        self.assertEqual(delivery.join(doc,dict(context,offline=True),{key:blob},{},authorized,1),['demo.echo'])
        for changed in [dict(admitted=False),dict(epoch=2),dict(offline=True),dict(origins=[]),dict(quota=1)]:
            self.rejects('.',delivery.join,doc,dict(context,**changed),{},{key:blob},authorized,1)
        self.rejects('stale',delivery.join,doc,context,{key:blob},{},authorized,2)
        self.rejects('permission_denied',delivery.join,doc,context,{key:blob},{},{},1)
        self.rejects('checksum_mismatch',delivery.join,doc,context,{},{key:blob[:-1]},authorized,1)
        self.rejects('dependency_failed',delivery.content,dict(doc,packages=[dict(row,dependencies=['demo.missing'])]),context)
        entries=delivery.projection(row,blob)
        for extra in [{'server/main.lua':b'x'},{'../client.lua':b'x'},{'client/auth.json':b'x'},
                      {'shared/topic.lua':b'Bearer forbidden'},{'client/MAIN.lua':b'x'},
                      {'package.toml':entries['package.toml'].replace(b'role = "client"',b'role = "server"')}]:
            bad=package.archive({**entries,**extra},resource=True)
            self.rejects('.',delivery.projection,dict(row,bytes=len(bad),sha256=package.digest(bad)),bad)

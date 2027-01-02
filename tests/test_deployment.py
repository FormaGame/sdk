"""Phase 09D contract interoperability and refusal vectors."""
from pathlib import Path
import sys
import unittest

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
import deployment as d
import server_delivery as delivery
import server_fixtures as fx
from server import EXAMPLES, schema as s, package, policy
from contract import read

ROOT=EXAMPLES/'deployment'


def get(name):
    return read(ROOT/(name+'.json'))


class Deployment(unittest.TestCase):
    def setUp(self):
        self.recipe=get('recipe')
        self.fields=get('settings')
        self.defs={'demo.voting':self.fields}
        self.plan=get('plan')
        self.inventory=get('inventory')
        self.tx=get('transaction')
        self.lock=(ROOT/'voting.lock').read_bytes()

    def test_closure(self):
        self.assertEqual(d.resolve(get('greybox'))['package'],[])
        self.assertEqual(d.resolve(get('multiple')),d.resolve(self.recipe))
        doc=get('multiple')
        chosen=['demo.echo']
        pins=d.resolve(doc,chosen,self.defs)
        self.assertEqual(pins,d.resolve(dict(doc,packages=doc['packages'][::-1]),chosen,self.defs))
        self.assertEqual(len(pins['package']),2)
        doc['optional']=[]
        doc['packages'][0]['dependencies']={'demo.echo':'1.0.0'}
        self.assertEqual(d.resolve(doc)['package'][1]['dependencies'],['demo.echo'])
        for change in [dict(required=chosen),dict(fingerprint='0'*64),dict(packages=doc['packages']*2)]:
            with self.assertRaises(SystemExit):
                d.resolve(dict(doc,**change))

    def test_refusals(self):
        for k,doc in get('rejected').items():
            with self.subTest(k=k), self.assertRaises(SystemExit):
                d.resolve(doc,definitions=self.defs)
        with self.assertRaisesRegex(SystemExit,'settings_integrity'):
            d.resolve(self.recipe,definitions={'demo.voting':dict(self.fields,version=2)})

    def test_remote(self):
        key=delivery.FIXTURE
        doc=get('remote')
        raw=(ROOT/'remote.json').read_bytes()
        proof=(ROOT/'remote.sig').read_bytes()
        owners={doc['id']:('community',doc['publisher'],package.key_id(key))}
        origins=[doc['origin']]
        self.assertEqual(d.approve(raw,proof,key,owners,origins,fixture=True),doc)
        for data,trust,allowed,fixture in [(raw,owners,origins,False),(raw,{},origins,True),
                                           (raw,owners,[],True),(raw+b' ',owners,origins,True)]:
            with self.assertRaises(SystemExit):
                d.approve(data,proof,key,trust,allowed,fixture=fixture)

    def test_visibility_and_precedence(self):
        rules,layers=d.settings(self.fields,[self.recipe['defaults']['demo.voting'],
            {'voting.option1':'Operator','voting.audit_tag':'example'}])
        for role in ('client','standalone','server'):
            values=policy.snapshot(rules,layers,role)
            self.assertEqual(values['voting.option1'],'Operator')
            self.assertEqual('voting.audit_tag' in values,role=='server')
        rules,layers=d.settings(get('chat'),secrets=['chat.webhook'])
        self.assertNotIn('chat.webhook',rules['rules'])
        self.assertNotIn(b'webhook',package.encode(layers))
        for name in ('clothing','environment'):
            d.settings(get(name))

    def test_setting_errors(self):
        for name,layer in [('chat',{'chat.webhook':'unsafe'}),('chat',{'chat.enabled':1}),
                           ('chat',{'chat.history':True}),('chat',{'chat.history':101}),
                           ('chat',{'chat.filter':'unsafe'}),('clothing',{'designer.colors':[1]}),
                           ('environment',{'sky.intensity':float('inf')}),('settings',{'voting.option1':''})]:
            with self.subTest(layer=layer), self.assertRaises(SystemExit):
                d.settings(get(name),[layer])
        for change in [dict(default='unsafe'),dict(required=True),dict(visibility='public')]:
            chat=get('chat')
            chat['fields'][-1].update(change)
            with self.assertRaises(SystemExit):
                d.settings(chat)

    def run_plan(self,doc,recipe=None,inventory=None,lock=None,**kwargs):
        return d.plan(doc,inventory or self.inventory,recipe or self.recipe,self.defs,lock or self.lock,
                      self.plan['components'],65536,profile_digest=self.plan['profileSha256'],**kwargs)

    def test_install_import_update(self):
        after=self.run_plan(self.plan)
        self.assertEqual(after,self.tx['installed'])
        imp=get('existing')
        doc=dict(self.plan,action='import',recipeSha256=d.digest(imp))
        with self.assertRaises(SystemExit):
            self.run_plan(doc,imp)
        self.assertEqual(self.run_plan(doc,imp,import_digest=imp['importSha256']),after)
        update=dict(self.recipe,upgrade=dict(previousSha256=self.plan['profileSha256'],migration='review'))
        doc=dict(self.plan,action='update',recipeSha256=d.digest(update),inventorySha256=d.digest(after))
        self.assertEqual(self.run_plan(doc,update,after)['generation'],2)
        with self.assertRaises(SystemExit):
            self.run_plan(doc,update,self.inventory)

    def test_plan_errors(self):
        rows=self.plan['components']
        for change in [dict(lockSha256='0'*64),dict(freeBytes=0),dict(action='update'),
                       dict(components=[dict(rows[0],channel='production'),*rows[1:]]),
                       dict(components=[dict(rows[0],buildId='wrong'),*rows[1:]])]:
            with self.assertRaises(SystemExit):
                self.run_plan(dict(self.plan,**change))
        lock=self.lock.replace(b'demo.voting',b'demo.forged')
        with self.assertRaisesRegex(SystemExit,'lock_mismatch'):
            self.run_plan(dict(self.plan,lockSha256=package.digest(lock)),lock=lock)

    def test_transaction(self):
        events=self.tx['events']
        result=get('result')
        rollback=self.tx['rollback']
        def check(rows,end):
            d.outcome(self.plan,self.inventory,self.tx['installed'],rows,end)
        check(events,result)
        check(events[:-1],rollback)
        check(events[:-1],dict(rollback,rollback='failed',recoverable=False))
        for rows,end in [(events[:-1],result),(events[::-1],result),(events[:1],rollback),
                         (events,dict(result,transaction='b'*32)),(events,dict(rollback,rollback='failed'))]:
            with self.assertRaises(SystemExit):
                check(rows,end)

    def test_local_only(self):
        doc=get('localDevelopment')
        cli=self.plan['components'][0]
        rows=[dict(cli,kind='client',buildId=doc['buildId']),dict(cli,kind='sdk',sha256=doc['sdkSha256'])]
        root=EXAMPLES/'two-player/experience'
        names,build,lock=d.discover(root,dict(self.inventory,components=rows),doc['sdkSha256'])
        doc['lockSha256']=lock
        def check(item):
            return d.local(item,doc['sdkSha256'],lock,names,build)
        self.assertEqual(check(doc),2)
        for change in [dict(remoteSession=True),dict(authorizedLocalLaunch=False),dict(developerMode=False),
                       dict(trustedInstall=False),dict(developerSupported=False),dict(buildId='stale')]:
            with self.assertRaises(SystemExit):
                check(dict(doc,**change))
        with self.assertRaisesRegex(SystemExit,'provision_sdk'):
            d.discover(root,dict(self.inventory,components=rows[:1]),doc['sdkSha256'])

    def test_optional_delivery(self):
        _,_,doc,blob=fx.manifests()
        row=doc['packages'][0]
        row['optional']=True
        key=row['sha256']
        ctx=dict(doc,quota=len(blob),origins=[fx.ORIGIN],admitted=True,offline=False)
        self.assertEqual(delivery.join(doc,ctx,{},{},{},1),[])
        ctx['selected']=[row['id']]
        part=dict(bytes=42,origin=row['origin'],epoch=1,session=doc['session'])
        self.assertEqual(delivery.acquire(doc,ctx,{key:blob},{}),[])
        for change,offset in [({},42),({'epoch':2},0),({'bytes':len(blob)},0),({'origin':'changed'},0)]:
            self.assertEqual(delivery.acquire(doc,ctx,{}, {key:dict(part,**change)})[0]['offset'],offset)
        approved=delivery.consent(row,'session','owner')
        self.assertNotEqual(approved,delivery.consent(row,'session','other'))
        self.assertNotEqual(approved,delivery.consent(dict(row,grants=[]),'session','owner'))
        doc['packages'].append(dict(row,id='demo.next',optional=False,dependencies=[row['id']]))
        with self.assertRaisesRegex(SystemExit,'required_optional'):
            delivery.content(doc,ctx)

    def test_lock_and_profile(self):
        self.assertEqual(d.locked_bytes(self.recipe,[],self.defs),self.lock)
        self.assertEqual(d.locked_bytes(get('greybox'),[],{}),b'')
        self.assertNotEqual(d.profile_digest(EXAMPLES/'greybox'),d.profile_digest(EXAMPLES/'two-player'))
        self.assertEqual(fx.RULES['deployment']['transaction'],list(s.PHASES))

    def test_signed_client_approval(self):
        import base64
        import subprocess
        import tempfile
        _,_,doc,blob=fx.manifests()
        row=doc['packages'][0]
        js="""const c=require('crypto'),k=c.generateKeyPairSync('ed25519');
        const pub=k.publicKey.export({format:'der',type:'spki'}).subarray(-32);
        const doc=JSON.parse(require('fs').readFileSync(0));
        if(doc.publisher) doc.publisher=c.createHash('sha256').update(pub).digest('hex');
        const raw=Buffer.from(JSON.stringify(doc));
        console.log(pub.toString('base64'),raw.toString('base64'),c.sign(null,raw,k.privateKey).toString('base64'))"""
        def sign(record,stem):
            key,raw,sig=subprocess.check_output(['node','-e',js],input=package.encode(record)).decode().split()
            Path(str(stem)+'.json').write_bytes(base64.b64decode(raw))
            Path(str(stem)+'.sig').write_bytes(package.encode(dict(schema=1,algorithm='Ed25519',
                                                               key_id=package.key_id(key),signature=sig)))
            return key
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp).resolve()
            session=sign(doc,root/'content')
            stem=root/row['sha256']
            stem.with_suffix('.forma').write_bytes(blob)
            key=sign(dict(read(EXAMPLES/'publisher.json'),channel='production'),str(stem)+'.publisher')
            signer=package.key_id(key)
            ctx=dict(doc,quota=len(blob),origins=[fx.ORIGIN],admitted=True,offline=False,activeEpoch=1,
                     serverKeyIds={},engineeringPublisherIds=[],publisherKeys={row['id']:key},
                     publisherOwners={row['id']:dict(channel='production',publisher=signer)},
                     effective={row['id']:row['grants']})
            def check():
                return delivery.verify_files('content',root/'content.json',root/'content.sig',session,ctx,root)
            with self.assertRaisesRegex(SystemExit,'consent_required'):
                check()
            ctx['approvals']={row['id']:delivery.consent(row,package.key_id(session),signer)}
            self.assertEqual(check(),[row['id']])
            ctx['effective']={}
            with self.assertRaisesRegex(SystemExit,'permission_denied'):
                check()

    def test_migration_inventory(self):
        from framework import ROOT as sdk, PUBLIC, source_paths
        table=read(sdk/'integration/09D-migration.json')
        self.assertEqual(table['publicDescriptors'],PUBLIC)
        self.assertEqual(table['contractSources'],{k:p.relative_to(sdk).as_posix() for k,p in source_paths().items()})
        files=package.files()
        self.assertEqual(table['archiveEntries'],{k:package.digest(v) for k,v in files.items()})
        self.assertEqual(table['archiveSha256'],package.digest(package.archive(files)))
        self.assertEqual(table['fingerprint'],fx.FP)

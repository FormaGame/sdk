"""Cross-consumer profile, control and installer regressions. No runtime credit."""
from copy import deepcopy
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
import server as sdk
import server_delivery as delivery
import server_fixtures as fixtures
from server import EXAMPLES, package, schema
from server_runtime import Control, Lifecycle

V=sdk.read(EXAMPLES/'maintenance.json')
try:
    sdk.toml(b'')
    TOML=True
except SystemExit:
    TOML=False


@unittest.skipUnless(TOML,'Python 3.11+ or tomli')
class Profiles(unittest.TestCase):
    def setUp(self):
        temp=tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root=Path(temp.name).resolve()
        self.p=self.root/'two-player'
        shutil.copytree(EXAMPLES/'two-player',self.p)
        self.op=self.p/'operator'
        self.cfg=self.p/'server.toml'

    def repin(self,path,data):
        text=self.cfg.read_text()
        self.cfg.write_bytes(text.replace(package.digest(path.read_bytes()),package.digest(data)).encode())
        path.write_bytes(data)

    def test_s23_pinned_bytes_and_rollback(self):
        self.assertEqual(sdk.profile(self.p),['demo.echo'])
        path=self.op/'config/demo.echo/server.json'
        initial=path.read_bytes()
        for data in [b'',initial+b' ',initial.replace(b'2',b'3')]:
            path.write_bytes(data)
            with self.assertRaises(SystemExit):
                sdk.profile(self.p)
        path.unlink()
        with self.assertRaises(SystemExit):
            sdk.profile(self.p)
        path.write_bytes(initial)
        self.repin(path,initial.replace(b'2',b'3'))
        sdk.profile(self.p)
        self.repin(path,initial.replace(b'2',b'999'))
        with self.assertRaises(SystemExit):
            sdk.profile(self.p)
        self.repin(path,initial)
        sdk.profile(self.p)

    def test_s23_selection_inventory(self):
        path=self.op/'selection.json'
        good=path.read_bytes()
        for bad in [b'{"slots":{},"slots":{},"replacements":{}}',
                    b'{"slots":{"hud":{"provider":"unlocked.x","version":"1.0.0"}},"replacements":{}}',
                    b'{"slots":{"unknown":"off"},"replacements":{}}',b'{}']:
            self.repin(path,bad)
            with self.assertRaises(SystemExit):
                sdk.profile(self.p)
            self.repin(path,good)
        chosen=b'{"slots":{"hud":{"provider":"demo.echo","version":"1.0.0"}},"replacements":{}}'
        self.repin(path,chosen)
        with self.assertRaisesRegex(SystemExit,'Missing provider grant'):
            sdk.profile(self.p)
        grants=['features.provide','hud.control']
        security=sdk.read(self.op/'security.json')
        security['resources']['demo.echo']['client']['allow']+=grants
        self.repin(self.op/'security.json',package.encode(security))
        pins=sdk.toml(self.cfg.read_bytes())['operator']
        sdk.operator_files(self.p,pins,{'demo.echo'},{'demo.echo':dict(version='1.0.0',capabilities=grants)})
        self.repin(path,chosen.replace(b'1.0.0',b'1.0.1'))
        with self.assertRaises(SystemExit):
            sdk.profile(self.p)
        self.repin(path,good)
        for name in ['permissions.json','extra.json','Selection2.json','config/demo.echo/other.json']:
            unexpected=self.op/name
            unexpected.write_bytes(b'{}')
            with self.assertRaises(SystemExit):
                sdk.profile(self.p)
            unexpected.unlink()
        for pins in V['invalidPins']:
            with self.assertRaises(SystemExit):
                schema.validate(schema.OPERATOR['properties']['files'],pins)

    def test_s23_profile_ownership(self):
        other=self.root/'second'
        shutil.copytree(self.p,other)
        with self.assertRaises(SystemExit):
            sdk.profile(other)
        (other/'server.toml').write_bytes(self.cfg.read_bytes().replace(b'two-player',b'second'))
        sdk.profile(other)
        (self.op/'access.json').write_bytes(b'')
        with self.assertRaises(SystemExit):
            sdk.profile(self.p)
        sdk.profile(other)
        grey=self.root/'greybox'
        shutil.copytree(EXAMPLES/'greybox',grey)
        (grey/'experience').mkdir()
        sdk.profile(grey)
        (grey/'operator').mkdir()
        (grey/'operator/access.json').write_bytes(b'')
        with self.assertRaises(SystemExit):
            sdk.profile(grey)

    def test_s25_installed_and_source(self):
        base=self.p/'experience'
        live=base/'resources'
        code=live/'demo.echo/server/main.lua'
        old=code.read_bytes()
        code.write_bytes(old+b' ')
        with self.assertRaises(SystemExit):
            sdk.profile(self.p)
        code.write_bytes(old)
        (live/'unexpected').mkdir()
        with self.assertRaises(SystemExit):
            sdk.profile(self.p)
        (live/'unexpected').rmdir()
        shutil.move(str(base/'packages'),self.root/'backup')
        sdk.profile(self.p)
        shutil.move(str(self.root/'backup'),base/'packages')
        shutil.rmtree(live/'demo.echo')
        with self.assertRaises(SystemExit):
            sdk.profile(self.p)
        live.rmdir()
        sdk.profile(self.p)


class Maintenance(unittest.TestCase):
    def test_s24(self):
        doc=V['access']['valid']
        self.assertFalse(sdk.permitted(doc,fixtures.PLAYER,'example'))
        bad=list(V['access']['invalid'])
        for key in ('allow','deny','roles'):
            x=deepcopy(doc)
            del x['everyone'][key]
            bad.append(x)
            for entries in (['x','x'],['x\n'],['*'],[1]):
                x=deepcopy(doc)
                x['everyone'][key]=entries
                bad.append(x)
        for identity in (fixtures.PLAYER.upper(),'bad',''):
            bad.append(dict(doc,players={identity:doc['everyone']}))
        for x in bad:
            with self.assertRaises(SystemExit):
                sdk.permitted(x,fixtures.PLAYER,'example')
        with self.assertRaises(SystemExit):
            package.parse(('{"%s":{},"%s":{}}'%(fixtures.PLAYER,fixtures.PLAYER)).encode())

    def session(self):
        c=Control(fixtures.vectors()['discovery'],True,schema.OPS)
        hello=V['serial'][0]
        c.request(hello['request'],0)
        c.response(hello['response'],1)
        return c

    def test_s26_supervised_peer(self):
        from server_runtime import supervised_peer
        d=fixtures.vectors()['discovery']
        def verify(record,peer=100,**opts):
            return supervised_peer(record,'two-player','fixture.server',100,peer,
                **dict(dict(same_process=True,owner_verified=True),**opts))
        self.assertEqual(verify(d),d['instance'])
        for opts in [dict(peer=101),dict(same_process=False),dict(owner_verified=False),dict(previous=d)]:
            with self.assertRaises(SystemExit):
                verify(d,**opts)
        for wrong in [dict(profile='other'),dict(buildId='other'),dict(pid=101)]:
            with self.assertRaises(SystemExit):
                verify(dict(d,**wrong))
        verify(dict(d,endpoint='e'*32,instance='b'*32),previous=d)
        locks=sdk.RULES['supervision']
        self.assertEqual((locks['lease'],locks['supervisor.lock'],locks['control.guard']),
                         ('native','supervisor','operator transaction'))
        self.assertEqual(locks['arguments'],['-FormaProfile=<absolute profile directory>','-unattended'])

    def test_s26_reuse_overlap_timeout(self):
        c=self.session()
        for pair in V['serial'][1:]:
            c.request(pair['request'],2)
            self.assertEqual(c.response(pair['response'],3),'ok')
        case=V['overlap']
        for msg,expected in [(case['second'],case['parsed']),(None,None)]:
            c=self.session()
            c.request(case['first']['request'],2)
            self.assertEqual(c.overlap(msg),expected)
            if msg:
                self.assertEqual(c.response(case['first']['response'],3),'ok')
            self.assertTrue(c.closed)
            with self.assertRaises(SystemExit):
                c.request(case['second'],4)
        for key,error in [('expired','timeout'),('stale','conflict')]:
            c=self.session()
            c.request(V[key]['request'],2)
            self.assertEqual(c.response(V[key]['response'],3),error)
            self.assertTrue(c.closed)
        r=Lifecycle({'demo.echo':[]})
        r.action('start','demo.echo')
        r.action('restart','demo.echo')
        self.assertEqual(r.generation['demo.echo'],V['stale']['currentGeneration'])
        with self.assertRaisesRegex(SystemExit,'conflict'):
            r.action('reload','demo.echo',expected=V['stale']['request']['body']['generation'])
        self.assertEqual(r.generation['demo.echo'],2)

    def test_s26_historical_native_pairs_only(self):
        raw=(ROOT/'history/08D/control-native.jsonl').read_bytes()
        self.assertEqual(package.digest(raw),'5923c17e63563cd2408dc0a7c1d70f31b928b7961ea46be57cd0618bf235ad2d')
        methods=set()
        for line in raw.splitlines():
            pair=package.parse(line)
            req,res=pair['request'],pair['response']
            for msg in [req,res]:
                schema.validate(schema.SCHEMAS['control'],msg)
            self.assertEqual(req['kind'],'request')
            self.assertIn(res['kind'],('error','result'))
            for key in ('v','instance','method','id'):
                self.assertEqual(req[key],res[key])
            methods.add(req['method'])
            if req['method']=='hello':
                with self.assertRaisesRegex(SystemExit,'incompatible'):
                    Control(dict(fixtures.vectors()['discovery'],instance=req['instance']),True,schema.OPS).request(req,0)
        self.assertEqual(methods,set(schema.BASE_METHODS))

    def test_s27_provenance(self):
        a,blob,*_=fixtures.manifests()
        dirty=V['modified']
        delivery.artifact(dirty,blob,dict(dirty,**dirty['requirements']))
        with self.assertRaises(SystemExit):
            delivery.artifact(dirty,blob,dict(a,**a['requirements']))
        for proof in V['invalidProvenance']+[dict(a['provenance'],channel='production')]:
            with self.assertRaises(SystemExit):
                delivery.provenance(dict(a,provenance=proof))
        with self.assertRaises(SystemExit):
            delivery.provenance({k:v for k,v in a.items() if k!='provenance'})
        prod=dict(a,configuration='Shipping',provenance=dict(a['provenance'],channel='production'))
        with self.assertRaises(SystemExit):
            delivery.provenance(prod)
        delivery.provenance(dict(prod,entrypoint=sdk.RULES['supervision']['shippingWin64']))

    def test_s27_embedded_version(self):
        a,blob,*_=fixtures.manifests()
        files=delivery.files(blob,1024,1)
        for dirty in (False,True):
            version={k:a[k] for k in ('framework','buildId','revision','platform','architecture','configuration')}
            version.update(engineRevision=a['engine']['revision'],engine=a['engine']['version'],
                engineChangelist=a['engine']['changelist'],sdkFingerprint=sdk.FP,program=a['entrypoint'],
                programSha256=package.digest(files[a['entrypoint']]),uncommittedChanges=dirty)
            files['version.json']=package.encode(version)
            blob=package.archive(files)
            doc=dict(a,sha256=package.digest(blob),bytes=len(blob),requiredFiles=[
                dict(path=k,bytes=len(v),sha256=package.digest(v)) for k,v in files.items()])
            host=dict(doc,**doc['requirements'])
            if dirty:
                with self.assertRaisesRegex(SystemExit,'Embedded version'):
                    delivery.artifact(doc,blob,host)
            else:
                delivery.artifact(doc,blob,host)

    def test_s27_independent_engineering_install(self):
        a,blob,*_=fixtures.manifests()
        raw=package.encode(a)
        # Ephemeral independent test key. Only the public key and signature leave Node.
        js="""const c=require('crypto'),k=c.generateKeyPairSync('ed25519');
        console.log(k.publicKey.export({format:'der',type:'spki'}).subarray(-32).toString('base64'),
          c.sign(null,require('fs').readFileSync(0),k.privateKey).toString('base64'))"""
        key,sig=subprocess.check_output(['node','-e',js],input=raw).decode().split()
        kid=package.key_id(key)
        with tempfile.TemporaryDirectory() as d:
            root=Path(d).resolve()
            manifest,proof,source=[root/name for name in sdk.RULES['distribution']['files']]
            manifest.write_bytes(raw)
            source.write_bytes(blob)
            proof.write_bytes(package.encode(dict(schema=1,algorithm='Ed25519',key_id=kid,signature=sig)))
            ctx=dict(a,**a['requirements'],manifestSha256=package.digest(raw),maxArchiveBytes=len(blob),
                     serverKeyIds=dict(engineering=kid,production=None))
            def verify(**override):
                return delivery.verify_files('artifact',manifest,proof,key,dict(ctx,**override),source)
            self.assertEqual(verify(),a['entrypoint'])
            for override in [dict(manifestSha256='0'*64),dict(serverKeyIds=dict(engineering=None,production=kid)),
                             dict(serverKeyIds=dict(engineering=kid,production=kid))]:
                with self.assertRaises(SystemExit):
                    verify(**override)
            (root/'unapproved').touch()
            with self.assertRaises(SystemExit):
                verify()

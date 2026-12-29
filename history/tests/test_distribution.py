import io
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch
import zipfile

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
import package as sdk
import publish
import release_fixtures


class Distribution(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tmp=tempfile.TemporaryDirectory()
        cls.root=Path(cls.tmp.name)
        cls.index=release_fixtures.generate(cls.root)
        cls.key=(cls.root/'public.key').read_text().strip()
        cls.commit=sdk.git('rev-parse','HEAD')

    @classmethod
    def tearDownClass(cls):
        cls.tmp.cleanup()

    def test_signed_vectors(self):
        for name in self.index:
            with self.subTest(name=name):
                if name in ('stable','stable-patch','candidate','cli'):
                    m=sdk.verify(self.root/name,self.key,True)
                    self.assertEqual(m['compatibility']['cli'],'^9.0.0' if name=='cli' else '^0.1.0')
                else:
                    with self.assertRaises(SystemExit):
                        sdk.verify(self.root/name,self.key,True)
        with self.assertRaises(SystemExit):
            sdk.verify(self.root/'stable',self.key)

    def test_layout(self):
        for channel,v in [('stable',None),('candidate','0.2.0-rc.1'),('development',None)]:
            m,data=sdk.build(channel,v,self.commit)
            self.assertEqual((m,data),sdk.build(channel,v,self.commit))
            files=sdk.unpack(data,m)
            self.assertEqual(set(files),sdk.COMMON | (sdk.CANDIDATE if channel=='candidate' else sdk.STABLE))
            with tempfile.TemporaryDirectory() as tmp:
                for name,content in files.items():
                    path=Path(tmp)/name
                    path.parent.mkdir(exist_ok=True,parents=True)
                    path.write_bytes(content)
                api=sdk.read(Path(tmp)/'schemas/api.json')
                self.assertEqual((Path(tmp)/'VERSION').read_text().strip(),api['version'])
                self.assertEqual(sum(len(g) for g in api['namespaces'].values()),34 if channel=='candidate' else 11)
                self.assertNotIn('Vehicles',api['namespaces'])
                self.assertNotIn(b'proposals/',data)
            with zipfile.ZipFile(io.BytesIO(data)) as z:
                for e in z.infolist():
                    self.assertEqual((e.create_system,e.external_attr,e.date_time,e.compress_type),
                                     (3,0o100644<<16,(1980,1,1,0,0,0),0))

    def test_stable_patch_release(self):
        for version in ('0.1.1', '0.1.2', '0.1.10'):
            tag = 'v' + version
            channel, release = sdk.from_tag(tag)
            self.assertEqual((channel, release), ('stable', version))
            m, data = sdk.build(channel, release, self.commit)
            self.assertEqual((m, data), sdk.build(channel, release, self.commit))
            self.assertEqual(m['version'], version)
            self.assertEqual(m['source']['tag'], tag)
            self.assertEqual(m['archive']['filename'], 'forma-sdk-'+version+'.zip')
            self.assertEqual(m['contract_version'], '0.1.0')
            self.assertEqual(m['compatibility']['runtime'], '^0.1.0')
            files = sdk.unpack(data, m)
            for path in ('VERSION', 'schemas/api.json', 'lua/library/forma.lua'):
                self.assertEqual(files[path], (ROOT/path).read_bytes())
            self.assertEqual(sdk.parse(files['compatibility/runtime.json'])['release'], version)
        for version in ('0.1.00','0.1.1-rc.1','0.1.1+build','0.1.18446744073709551616','0.2.1'):
            with self.assertRaises(SystemExit):
                sdk.from_tag('v'+version)
        for contract in ('0.1.11', '0.0.0'):
            with self.assertRaises(SystemExit):
                sdk.manifest_check(dict(m,contract_version=contract,
                                        compatibility=dict(m['compatibility'],runtime='^'+contract)))

    def test_tags_and_manifest(self):
        self.assertEqual(sdk.from_tag('v0.1.0'),('stable','0.1.0'))
        self.assertEqual(sdk.from_tag('v0.2.0-rc.10'),('candidate','0.2.0-rc.10'))
        for tag in ('v0.2.0','v1.0.0','v0.1.0-rc.1','v0.2.0-rc.0','0.1.0','v0.2.0-rc.01',
                    'v0.1.0+build','v0.1.0-dev.0','v0.1.0\n','v0.2.0-rc.1/../../evil'):
            with self.assertRaises(SystemExit):
                sdk.from_tag(tag)
        m=sdk.read(self.root/'stable/manifest.json')
        for patch_data in (dict(schema=True),dict(extra=42),dict(channel='candidate'),
                           dict(version='01.1.0'),dict(source={}),dict(archive=dict(m['archive'],size=True))):
            with self.assertRaises(SystemExit):
                sdk.manifest_check({**m,**patch_data})

    def test_exact_bytes_and_missing_credentials(self):
        m,data=sdk.build('stable',None,self.commit)
        with patch.dict(os.environ,{'SDK_SIGNING_KEY':'','SDK_SIGNING_PUBLIC_KEY':''}):
            with self.assertRaises(SystemExit):
                sdk.assets(m,data,True)
        entries,_=sdk.assets(m,data)
        entries['manifest.json']+=b' '
        entries['checksums.sha256']=sdk.checksums(entries)
        sdk.write(self.root/'tampered',entries)
        with self.assertRaises(SystemExit):
            sdk.verify(self.root/'tampered',self.key,True)

    def test_ephemeral_signing(self):
        # Private material exists only inside the test process and signer.
        code="""const crypto=require('node:crypto')
const {privateKey,publicKey}=crypto.generateKeyPairSync('ed25519')
process.stdout.write(privateKey.export({format:'der',type:'pkcs8'}).toString('base64')+' '+
Buffer.from(publicKey.export({format:'jwk'}).x,'base64url').toString('base64'))"""
        secret,pub=subprocess.check_output(['node','-e',code],text=True).split()
        with patch.dict(os.environ,{'SDK_SIGNING_KEY':secret,'SDK_SIGNING_PUBLIC_KEY':pub}):
            assets,_=sdk.assets(*sdk.build('stable',None,self.commit),production=True)
            sdk.write(self.root/'ephemeral',assets)
            sdk.verify(self.root/'ephemeral',pub)
            os.environ['SDK_SIGNING_PUBLIC_KEY']=self.key
            with self.assertRaises(SystemExit):
                sdk.assets(*sdk.build('stable',None,self.commit),production=True)

    def test_draft_resume(self):
        entries={'manifest.json':b'a','manifest.sig':b'b','checksums.sha256':b'c','forma-sdk-0.1.0.zip':b'd'}
        draft=dict(id=1,draft=True,tag_name='v0.1.0',prerelease=False,
                   assets=[dict(name='manifest.json',size=1,state='uploaded',id=2)])
        calls=[]
        def fake(endpoint,*args,data=None):
            if '?' in endpoint and 'uploads.' not in endpoint:
                return json.dumps([[draft]]).encode()
            if '/assets/' in endpoint:
                return entries[draft['assets'][int(endpoint.split('/')[-1])-2]['name']]
            if endpoint.startswith('https://uploads.'):
                name=endpoint.split('=')[-1]
                self.assertIsNone(data)
                path=Path(args[args.index('--input')+1])
                self.assertTrue(path.is_file())
                self.assertEqual(path.read_bytes(),entries[name])
                calls.append('upload')
                draft['assets'].append(dict(name=name,size=1,state='uploaded',id=len(draft['assets'])+2))
            elif '/commits/' in endpoint:
                return sdk.encode({'sha':self.commit})
            elif 'PATCH' in args:
                calls.append('publish')
                draft['draft']=False
            return sdk.encode(draft)
        with patch.object(publish,'gh',side_effect=fake):
            for _ in range(2):
                publish.publish('v0.1.0',entries,self.commit)
            self.assertEqual(calls,['upload']*3+['publish'])
            with self.assertRaises(SystemExit):
                publish.publish('v0.1.0',{**entries,'manifest.json':b'x'},self.commit)
            draft['assets'].pop()
            with self.assertRaises(SystemExit):
                publish.publish('v0.1.0',entries,self.commit)
            draft['draft']=True
            with self.assertRaises(SystemExit):
                publish.publish('v0.1.0',{**entries,'manifest.json':b'x'},self.commit)
            self.assertEqual(calls,['upload']*3+['publish'])

    def test_new_candidate_draft_never_publishes_partial_upload(self):
        tag='v0.2.0-rc.1'
        draft=dict(tag_name=tag,id=4,draft=True,prerelease=True,assets=[])
        entries={p.name:p.read_bytes() for p in (self.root/'candidate').iterdir()}
        def fake(endpoint,*args,data=None):
            if '--paginate' in args:
                return b'[[]]'
            if endpoint==publish.API:
                self.assertTrue(json.loads(data)['draft'])
                self.assertTrue(json.loads(data)['prerelease'])
            self.assertNotIn('PATCH',args)
            return sdk.encode(draft)
        with patch.object(publish,'gh',side_effect=fake):
            with self.assertRaisesRegex(SystemExit,'Incomplete draft'):
                publish.publish(tag,entries,self.commit)
            with self.assertRaisesRegex(SystemExit,'Incomplete local'):
                publish.publish(tag,{},self.commit)

    def test_platform_independent_archive(self):
        import re
        import stat
        reserved = re.compile(r'^(con|prn|aux|nul|com[1-9]|lpt[1-9])(?:\.|$)', re.I)
        local_path = re.compile(r'(?i)(?:[a-z]:[\\/]|\\\\[^\\]+\\|/(?:Users|home|private|tmp|var|opt|mnt)/)')
        for channel, version in [('stable', None), ('candidate', '0.2.0-rc.1')]:
            manifest, raw = sdk.build(channel, version, self.commit)
            self.assertEqual(manifest['archive']['filename'], 'forma-sdk-'+manifest['version']+'.zip')
            with zipfile.ZipFile(io.BytesIO(raw)) as archive:
                seen = {}
                for entry in archive.infolist():
                    parts = entry.filename.split('/')
                    for i, part in enumerate(parts):
                        self.assertRegex(part, r'^[A-Za-z0-9_-][A-Za-z0-9_.-]*$')
                        self.assertFalse(part.endswith('.') or reserved.match(part), entry.filename)
                        prefix = '/'.join(parts[:i+1])
                        self.assertEqual(seen.setdefault(prefix.casefold(), prefix), prefix)
                    mode = entry.external_attr >> 16
                    self.assertTrue(stat.S_ISREG(mode))
                    self.assertEqual(mode & 0o111, 0)
                    text = archive.read(entry).decode('utf-8')
                    self.assertFalse(text.startswith('\ufeff'))
                    self.assertNotIn('\r', text)
                    self.assertNotRegex(text, local_path, entry.filename)

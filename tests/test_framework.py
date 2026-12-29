"""SDK regression tests. Native implementations require independent results."""
from pathlib import Path
from copy import deepcopy
import sys
import tempfile
import unittest

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
import consent
import development
import framework
import package
from contract import read


class ConsentTests(unittest.TestCase):
    def setUp(self):
        self.cases={c['id']:c for c in read(ROOT/'fixtures/consent.json')}
        self.store=consent.LocalApprovals()
        self.requests=self.cases['reload']['messages'][1]['body']['packages']
        self.store.approve('root',self.requests)

    def test_roles_and_revocation(self):
        caps=self.requests[0]['capabilities']
        def actual(role='standalone',folder='root',requested=caps,**opts):
            return consent.grants('demo.hello',role,requested,caps,caps,approval=self.store,
                                  folder=folder,developer=True,trusted=True,**opts)
        self.assertEqual(actual(),set(caps))
        for role in ['client','server']:
            self.assertFalse(actual(role))
        self.assertFalse(actual(folder='copy'))
        self.assertFalse(actual(requested=caps+['timers']))
        self.assertFalse(actual(host=read(ROOT/'fixtures/operator/security.json')))
        self.assertTrue(self.store.covers('root',self.requests))
        self.store.revoke('root')
        self.assertFalse(actual())
        self.store.approve('root',self.requests)
        self.store.reset()
        self.assertFalse(actual())
        with self.assertRaises(SystemExit):
            self.store.approve('root',[dict(resource='demo.hello',capabilities=['*'])])

    def test_player(self):
        doc=dict(version=1,allow=['gate.enter'],deny=[])
        self.assertTrue(consent.player_allowed(doc,'gate.enter'))
        doc['deny']=doc['allow']
        self.assertFalse(consent.player_allowed(doc,'gate.enter'))
        self.assertFalse(consent.player_allowed(None,'gate.enter'))
        with self.assertRaises(SystemExit):
            consent.player_allowed(dict(doc,allow=['*']),'gate.enter')

    def test_prior_peers(self):
        body=self.cases['reload']['messages'][0]['body']
        for versions,selected in [([1],1),([1,2],2),([2],2),([3],None)]:
            self.assertEqual(consent.negotiate(versions),selected)
        def old(versions,approved=True):
            return development.negotiate(dict(body,versions=versions),'1.0.0',body['lock'],approved)
        self.assertEqual(old([2]),'unsupported_version')
        self.assertEqual(old([2,1],False),'unauthorized')
        self.assertEqual(old([2,1]),'ready')

    def test_decode(self):
        packet=development.frame(self.cases['reload']['messages'][0])
        for bad in [packet[:-1],packet+b'x',packet[:4],packet+packet]:
            with self.assertRaises(SystemExit):
                consent.decode(bad,'cli')
        with self.assertRaises(SystemExit):
            consent.decode(packet,'runtime')
        with self.assertRaises(SystemExit):
            development.decode(packet,'cli')

    def test_sequence(self):
        for c in self.cases.values():
            self.assertEqual(consent.exchange(c['messages']),c['result'])
        good=self.cases['reload']['messages']
        with self.assertRaises(SystemExit):
            consent.validate_message(good[2],'cli')
        for i,change in [(0,dict(versions=[1])),(1,dict(deadlineMs=1)),(2,dict(lock='f'*64)),
                         (4,dict(resource='demo.other')),(5,dict(generation=2)),(6,dict(checksum='e'*64)),
                         (6,dict(generation=1))]:
            bad=deepcopy(good)
            bad[i]['body'].update(change)
            with self.subTest(i=i),self.assertRaises(SystemExit):
                consent.exchange(bad)
        for bad in [good[:2],good[:2]+good[3:],good[:1]+good,good[:3]+good[5:],
                    self.cases['revocation']['messages']+good[3:],
                    good[:-1]+[dict(good[-1],session='f'*32)]]:
            with self.assertRaises(SystemExit):
                consent.exchange(bad)


class DistributionTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.m,cls.data=package.build('1'*40)
        cls.assets,cls.key=package.assets(cls.m,cls.data)

    def test_external_trust(self):
        with tempfile.TemporaryDirectory() as tmp:
            directory=Path(tmp)
            package.write(directory,self.assets)
            self.assertEqual(package.verify(directory,self.key,True),self.m)
            with self.assertRaises(SystemExit):
                package.verify(directory,self.key)
            for name in self.assets:
                path=directory/name
                path.write_bytes(path.read_bytes()+b' ')
                with self.assertRaises(SystemExit):
                    package.verify(directory,self.key,True)
                path.write_bytes(self.assets[name])

    def test_invalid_archive(self):
        for change in [{'../escape':b'x'},{'VERSION':b'wrong'},{'compatibility/fingerprint.sha256':b'0'},
                       {'schemas/api.json':b'{"version":1,"version":2}'},{'lua/library/forma.lua':b'untyped'}]:
            blob=package.archive({**package.files(),**change})
            m=deepcopy(self.m)
            m['archive'].update(sha256=package.digest(blob),size=len(blob))
            with self.assertRaises(SystemExit):
                package.unpack(blob,m)
        for change in [dict(schema=True),dict(version='2.0.0'),dict(channel='other'),dict(extra=True)]:
            with self.assertRaises(SystemExit):
                package.manifest_check(dict(self.m,**change))

    def test_clean_extraction(self):
        self.assertEqual(package.build('2'*40)[1],self.data)
        (ROOT/'dist').mkdir(exist_ok=True)
        with tempfile.TemporaryDirectory(dir=ROOT/'dist') as work:
            tmp=Path(work)/'sdk'
            source=Path(work)/'source'
            package.write(source,self.assets)
            package.verify(source,self.key,True,tmp)
            with self.assertRaises(SystemExit):
                package.verify(source,self.key,True,tmp)
            for path in ['lua/library/forma.lua','webui/forma.d.ts','examples/first-project/experience.toml']:
                self.assertEqual((Path(tmp)/path).read_bytes(),(ROOT/package.INCLUDED[path]).read_bytes())
            self.assertEqual(read(Path(tmp)/'schemas/api.json'),read(ROOT/'schemas/api.json'))

    def test_fingerprint_and_parity(self):
        schemas=framework.public()
        fp=framework.fingerprint(schemas)
        self.assertEqual(fp,(ROOT/'compatibility/fingerprint.sha256').read_text().strip())
        schemas['bindings']['bindings']['Log.Info'].update(evidence=[dict(timestamp=123,path='build')])
        self.assertEqual(framework.fingerprint(dict(reversed(list(schemas.items())))),fp)
        schemas['api']['namespaces']['Log'][0]['name']='Other'
        self.assertNotEqual(framework.fingerprint(schemas),fp)
        with self.assertRaisesRegex(SystemExit,'calls ID drift'):
            framework.parity(framework.BASE,schemas['api'],read(ROOT/'fixtures/parity.json')['properties'])

    def test_paths(self):
        paths=read(ROOT/'fixtures/path-map.json')
        for name in ['files','activeReplacements']:
            for dest in paths[name].values():
                self.assertTrue((ROOT/dest).exists(),dest)

    def test_boundary_vectors(self):
        vectors=read(ROOT/'fixtures/boundaries.json')
        for row in vectors['random']:
            seed=(row['seed']%2**32) or 0x6D2B79F5
            n=(seed*1664525+1013904223+2*row['stream'])%2**32
            self.assertEqual((n,n,n/2**32),(row['integer'],row['nextSeed'],row['value']))
        x,y,z=vectors['coordinate']['sdk']
        self.assertEqual([100*x,-100*y,100*z],vectors['coordinate']['engine'])
        zone=vectors['zone']
        events=['zone.entered' if b else 'zone.exited' for a,b in zip([False]+zone['inside'],zone['inside']) if a!=b]
        self.assertEqual(events,zone['events'])
        registry=read(framework.BASE/'generated/registry.json')['events']
        for name in events:
            self.assertEqual(registry[name]['fields'],dict(zone='string',player='FormaPlayerId'))
        self.assertEqual(vectors['counts']['callbackEntries'][1],vectors['counts']['readDuringFrame3'])
        self.assertEqual(vectors['exports']['implicit'],vectors['exports']['packageVersion'])

"""Static proposal gates. Native execution requires independent evidence."""
from pathlib import Path
import copy
import sys
import unittest
from unittest.mock import patch

ROOT=Path(__file__).resolve().parents[1]
BASE=ROOT/'proposals/v1'
sys.path.insert(0,str(ROOT/'scripts'))
import contract
import creator
import candidate
import package


class CreatorTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.api=contract.read(BASE/'generated/api.json')
        cls.reg=cls.api['registry']
        cls.bindings=contract.read(BASE/'generated/bindings.json')['bindings']

    def test_projection(self):
        projected,calls,deferred=candidate.project(self.api)
        self.assertEqual(len(calls),34)
        self.assertEqual(projected,contract.read(ROOT/'candidates/0.2.0/generated/api.json'))
        self.assertEqual(deferred,contract.read(ROOT/'candidates/0.2.0/generated/deferred.json'))
        self.assertEqual(calls.keys() | deferred.keys(),self.bindings.keys())
        for channel,version,v in [('stable','0.1.2','0.1.0'),('candidate','0.2.0-rc.1','0.2.0')]:
            archive=package.files(channel,version,v)
            for blob in archive.values():
                for word in (b'Forma.Hooks.',b'FormaNativeName',b'FormaComponentConfig',b'session.hello'):
                    self.assertNotIn(word,blob)

    def test_binding_inventory(self):
        names=set()
        cases=contract.read(BASE/'conformance/cases.json')
        for ns,fs in self.api['namespaces'].items():
            for f in fs:
                key=ns+'.'+f['name']
                d=self.bindings[key]
                self.assertEqual(d['id'],'forma.lua.'+key)
                names.add(d['id'])
                for field in ('returns','parameters','authority','errors','requiredFeatures','capability','nativeStatus'):
                    self.assertEqual(d[field],f[field])
                self.assertEqual(d['tests'],[c['id'] for c in cases if c['api']==key])
                self.assertEqual(d['execution']=='async','completion' in f)
                self.assertTrue(d['module'] and d['thread'] and d['probes'] and d['limits'])
                if d['nativeStatus']=='pending':
                    self.assertFalse(d['evidence'])
        self.assertEqual(len(names),len(self.bindings))
        self.assertEqual(self.bindings['Travel.Resolve']['environments'],['server'])
        self.assertNotIn('server',self.bindings['Media.Play']['environments'])
        self.assertNotIn('client',self.bindings['Player.Possess']['environments'])

    def test_registry(self):
        self.assertEqual(self.reg,contract.read(BASE/'generated/registry.json'))
        self.assertEqual(len(self.reg['components']),27)
        for group,entries in self.reg.items():
            for name,e in entries.items():
                self.assertEqual(e['id'],'forma.'+group+'.'+name)
                for key,rules in e['operations'].items():
                    self.assertEqual(set(e['environments']),rules['floors'].keys())
                    self.assertIn(self.bindings[key]['capability'],rules['grants'])
                    if key!='Features.Get':
                        self.assertIn(e['capability'],rules['grants'])
                    if group!='slots':
                        self.assertTrue(any('"'+name+'"' in v for v in self.bindings[key]['variants']))
        self.assertNotIn('Hooks.Replace',self.reg['hooks']['entity.destroy']['operations'])
        self.assertEqual(self.api['types']['FormaDamageApplyPatch'],{'amount?':'number'})
        self.assertIn('health.read',contract.read(BASE/'generated/examples.json')['26-shield.lua']['capabilities'])
        self.assertEqual(self.reg['events']['input.action']['maxHz'],10)

    def test_reject_registry_drift(self):
        for section,name,change in [
            ('hooks','damage.apply',dict(mutable=['entity'])),
            ('hooks','damage.apply',dict(gate='Player.Possess')),
            ('hooks','entity.destroy',dict(replaceable=True)),
            ('events','input.action',dict(authority='local')),
            ('events','physics.contact',dict(filter=None)),
            ('events','storage.committed',dict(fields={'data':'FormaUnknown'})),
            ('components','light',dict(config='UClass')),
            ('slots','hud',dict(version='latest'))
        ]:
            reg=contract.read(BASE/'platform/registry.json')
            reg[section][name].update(change)
            with self.subTest(name=name),patch.object(creator,'read',side_effect=[reg,contract.read(BASE/'platform/selection.json')]),self.assertRaises(SystemExit):
                contract.compile_api(BASE,contract.read(ROOT/'schemas/api.json'))

    def test_provider_selection(self):
        spec=contract.read(BASE/'platform/selection.json')
        creator.selection(spec,self.reg)
        for group,key,value in [('slots','security','off'),('slots','hud',['demo.a','demo.b']),
                                ('slots','map',dict(version='2.0.0',provider='demo.map')),
                                ('slots','hud',dict(version='1.0.0',provider='demo.con')),
                                ('replacements','entity.destroy',dict(version='1.0.0',provider='demo.mod'))]:
            data=copy.deepcopy(spec)
            data[group][key]=value
            with self.assertRaises(SystemExit):
                creator.selection(data,self.reg)

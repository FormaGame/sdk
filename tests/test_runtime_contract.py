"""Proposal-level differential checks. No result here certifies an engine build."""
from pathlib import Path
import sys
import unittest

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
import contract
import runtime_contract as runtime

BASE=runtime.BASE


class RuntimeContract(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.api=contract.read(BASE/'generated/api.json')
        cls.catalog=contract.read(BASE/'generated/bindings.json')['bindings']
        cls.registry=cls.api['registry']
        cls.cases=contract.read(BASE/'conformance/cases.json')

    def test_each_binding_has_two_distinct_cases(self):
        index=runtime.validate_pairs(self.catalog,self.cases)
        for key,row in self.catalog.items():
            yes,no=index['accept-'+key],index['reject-'+key]
            self.assertEqual(yes['expected'],row['acceptance'])
            self.assertEqual(no['input'],row['rejection'])
            self.assertIn(yes['id'],row['tests'])
            self.assertIn(no['id'],row['tests'])
            self.assertEqual(row['requiredGrants'],sorted({row['capability'],*runtime.EXTRA.get(key,[])}))
            self.assertTrue(set(row['requiredGrants'])<=set(yes['capabilities']))
        for mutation in (dict(id='unmapped'),dict(error='unknown'),dict(api='Log.Info')):
            cases=list(self.cases)
            cases[-1]=dict(cases[-1],**mutation)
            with self.assertRaises(SystemExit):
                runtime.validate_pairs(self.catalog,cases)

    def test_every_selector_and_role(self):
        for entries in self.registry.values():
            for e in entries.values():
                for op,rules in e['operations'].items():
                    self.assertIn(e['id'],self.catalog[op]['selectors'])
                    for role in contract.ROLES['local']:
                        if role not in rules['floors']:
                            self.assertEqual(runtime.guard(e,op,role,[],[],'1.0.0'),'unsupported_environment')
                            continue
                        caps=set(rules['grants'])
                        features=set(rules['features'][role])
                        floor=rules['floors'][role]
                        self.assertEqual(runtime.guard(e,op,role,caps,features,floor),'ok')
                        self.assertEqual(runtime.guard(e,op,role,caps,features,'0.1.0'),'unavailable')
                        for cap in caps:
                            self.assertEqual(runtime.guard(e,op,role,caps-{cap},features,floor),'permission_denied')
                        for feature in features:
                            self.assertEqual(runtime.guard(e,op,role,caps,features-{feature},floor),'unavailable')

    def test_each_filter_is_scoped(self):
        for entry in self.registry['events'].values():
            k=entry['filter']
            if k:
                self.assertTrue(runtime.eligible(entry,{k:'a'},{k:'a'}))
                self.assertFalse(runtime.eligible(entry,{k:'a'},{k:'b'}))
            with self.assertRaises(SystemExit):
                runtime.eligible(entry,{'secret':'a'},{})
            if entry['frequency']=='sample':
                with self.assertRaises(SystemExit):
                    runtime.eligible(entry,{}, {})
            else:
                self.assertTrue(runtime.eligible(entry,{},{}))

    def test_hook_decisions(self):
        initial={'entity':'A','amount':8,'kind':'demo.frost'}
        patch=lambda amount:dict(action='patch',patch={'amount':amount})
        self.assertEqual(runtime.plan(self.api,'damage.apply',initial,[patch(4),patch(3)])[1]['amount'],3)
        self.assertEqual(runtime.plan(self.api,'damage.apply',initial,[patch(4),dict(action='cancel')]),('blocked',initial))
        for bad in [None,{},dict(action='pass',patch={}),patch(float('inf')),patch(True),patch('5'),
                    dict(action='patch',patch={'entity':'B'})]:
            with self.assertRaisesRegex(SystemExit,'callback_error'):
                runtime.plan(self.api,'damage.apply',initial,[patch(4),bad])
            self.assertEqual(initial['amount'],8)
        for name,entry in self.registry['hooks'].items():
            self.assertEqual(runtime.plan(self.api,name,{},[{'action':'pass'}]),('ok',{}))
            self.assertEqual(bool(entry['mutable']),'Hooks.Replace' in entry['operations'])
            for k in entry['immutable']:
                with self.assertRaises(SystemExit):
                    runtime.plan(self.api,name,{},[dict(action='patch',patch={k.rstrip('?'):1})])

    def test_every_provider_has_consumer_code(self):
        samples=BASE/'examples'
        sources={'demo.instruments':'27-hud.lua','demo.pilot':'29-providers.lua','demo.civic':'civic/client/main.lua','demo.voice':'30-voice-provider.lua'}
        selection=contract.read(BASE/'platform/selection.json')
        self.assertEqual(selection['slots'].keys(),self.registry['slots'].keys())
        for slot,choice in selection['slots'].items():
            code=(samples/sources[choice['provider']]).read_text()
            self.assertIn('Forma.Features.Register("'+slot+'"',code)
        self.assertIn('Forma.Hooks.Replace("character.respawn"',(samples/'28-clinic.lua').read_text())

    def test_constraints(self):
        runtime.validate_bounds(self.api,self.catalog)
        with self.assertRaises(SystemExit):
            runtime.validate_bounds(dict(self.api,types={}),self.catalog)
        self.assertEqual(self.catalog['Hooks.Before']['constraints']['inclusive']['priority'],[-100,100])
        self.assertEqual(self.catalog['Damage.Resolve']['requiredGrants'],['damage.apply','health.control'])

    def test_matrix(self):
        rows=list(runtime.matrix(self.catalog,self.registry,self.cases))
        self.assertEqual(len(rows),len(dict(rows)))
        outcomes=dict(rows)
        self.assertEqual(outcomes['binding/Player.Possess/client/role'],'unsupported_environment')
        self.assertEqual(outcomes['binding/Log.Info/standalone/deny/log'],'lua_error')
        self.assertEqual(outcomes['binding/Session.Search/client/without/admission'],'unavailable')
        self.assertEqual(outcomes['target/forma.events.input.action/NativeEvents.Subscribe/server'],'unsupported_environment')
        self.assertEqual(outcomes['case/reject-Player.GetId/standalone'],'invalid_handle')
        self.assertRegex(runtime.digest(BASE),'^[a-f0-9]{64}$')

    def test_native_report_is_closed(self):
        expected={'fixture':'blocked'}
        obs=dict(id='fixture',orphans=0,passed=True,code='blocked',test='fixture',evidence='fixture')
        report=dict(revision='a'*40,platform='Win64',contract='example',observations=[obs])
        runtime.verify(report,expected,'example')
        for update in (dict(platform='other'),dict(contract='old'),dict(observations=[]),
                       dict(observations=[obs,obs]),dict(observations=[dict(obs,code='ok')]),
                       dict(observations=[dict(obs,passed=False)]),dict(observations=[dict(obs,orphans=1)]),
                       dict(observations=[dict(obs,evidence='')])):
            with self.assertRaises(SystemExit):
                runtime.verify(dict(report,**update),expected,'example')

    def test_role_scoped_verification(self):
        props=contract.read(BASE/'generated/properties.json')['properties']
        all_rows=list(runtime.matrix(self.catalog,self.registry,self.cases,props))
        standalone=runtime.filter_role(all_rows,'standalone')
        client=runtime.filter_role(all_rows,'client')
        server=runtime.filter_role(all_rows,'server')
        self.assertEqual(len(standalone)+len(client)+len(server),len(all_rows))
        self.assertEqual(len(all_rows),18266)
        expected={'case/core-01/standalone':'ok'}
        obs=dict(id='case/core-01/standalone',orphans=0,passed=True,code='ok',test='t',evidence='e')
        report=dict(revision='a'*40,platform='Win64',contract='example',role='standalone',observations=[obs])
        runtime.verify(report,expected,'example',role='standalone')
        with self.assertRaises(SystemExit):
            runtime.verify(report,expected,'example',role='all')
        with self.assertRaises(SystemExit):
            runtime.verify(dict(report,role='server'),expected,'example',role='standalone')
        no_role=dict(report)
        no_role.pop('role')
        with self.assertRaises(SystemExit):
            runtime.verify(no_role,expected,'example',role='standalone')

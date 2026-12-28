import copy
import json
from pathlib import Path
import sys
import unittest

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
import candidate
import contract as c
import policy
import scenarios

BASE=policy.BASE


def source():
    return c.read(ROOT/'schemas/api.json')


class CandidateTests(unittest.TestCase):
    def setUp(self):
        self.host=c.read(BASE/'operator/security.json')

    def test_rebuild(self):
        first=candidate.build(BASE,source())
        self.assertEqual(first,candidate.build(BASE,source()))
        c.outputs(BASE,first,True)
        api=json.loads(first['api.json'])
        self.assertEqual(sum(map(len,api['namespaces'].values())),34)
        self.assertEqual(api['environments'],['standalone'])
        for name in ('Forma.Network','FormaEntityHandle','Forma.Events.Publish','Forma.Vehicles','FormaDesign'):
            self.assertNotIn(name,first['lua/forma.lua'])
        self.assertIn('FormaTaskHandle',api['handles'])
        self.assertIn('FormaCommandContext',api['types'])

    def test_future_dependency(self):
        api,_=c.compile_api(ROOT/'proposals/v1',source())
        api['types']['FormaEventReport']['bad']='FormaUnknown'
        with self.assertRaises(SystemExit):
            candidate.project(api)

    def test_policy(self):
        policy.validate(c.read(BASE/'conformance/legacy-policy.json'))
        with self.assertRaises(SystemExit):
            policy.validate(c.read(BASE/'conformance/invalid-policy.json'))
        for bad in ({'allow':['unknown']},{'client':{'allow':['log','log']}},
                    {'limits':{'timers':129}}, {'other':{}}, {'limits':{'memoryMiB':True}}):
            self.host['resources']['demo.shop']=bad
            with self.assertRaises(SystemExit):
                policy.validate(self.host)

    def test_precedence(self):
        def grants(role='standalone',trusted=True):
            return policy.effective(self.host,'demo.shop',role,['log','timers','commands'],
                                    ['log','timers'],['log','timers'],trusted)
        self.assertEqual(grants(),{'log','timers'})
        self.assertFalse(grants('client'))
        self.assertFalse(grants(trusted=False))
        self.host['resources']['demo.shop']['deny']=['log']
        self.assertEqual(grants(),{'timers'})
        self.host['deny'].append('timers')
        self.assertFalse(grants())

    def test_config(self):
        cfg=BASE/'operator/config/demo.shop'
        schema=c.read(cfg/'rules.json')
        layers={p.stem:c.read(p) for p in cfg.glob('*.json') if p.stem!='rules'}
        visible=policy.snapshot(schema,layers,'client')
        self.assertEqual(visible['shop.sku'],'cap')
        self.assertEqual(policy.snapshot(schema,layers,'server')['shop.region'],'north')
        self.assertEqual(policy.lookup(schema,visible,'client','shop.region',False),False)
        for key,value in [('shop.region',()),('shop.delay',('wrong',)),('shop..name',(1,))]:
            with self.assertRaises(SystemExit):
                policy.lookup(schema,visible,'client',key,*value)
        for value in (0,False,''):
            self.assertIs(policy.lookup(schema,{'a':value},'client','a',123),value)
        for bad in ({'shop':{'delay':0}},{'shop':{'tags':[5]}},{'unknown':1},{'shop':{'region':'leak'}}):
            layers['overrides']['values']=bad
            with self.assertRaises(SystemExit):
                policy.snapshot(schema,layers,'client')

    def test_adapter(self):
        case=c.read(BASE/'conformance/scenarios.json')[0]
        actual=dict(case['expect'],id=case['id'],steps=['passed'])
        scenarios.check_result(case,actual)
        for bad in (dict(steps=[]),dict(id='wrong'),dict(cleanup={}),dict(events=[])):
            with self.assertRaises(SystemExit):
                scenarios.check_result(case,{**actual,**bad})

    def test_lua_checks(self):
        _,catalog=c.compile_api(ROOT/'proposals/v1',source())
        self.assertEqual(c.references('local log = Forma.Log.Info\nlog("ok")',catalog),['Log.Info'])
        for source_text in ('local f = Forma.Unknown.X\nf()', 'local a,b = Forma.Config.Get("key")',
                            'Forma.Commands.Execute("a", {}, {})'):
            with self.assertRaises(SystemExit):
                c.references(source_text,catalog)

    def test_docs(self):
        index=c.read(ROOT/'proposals/v1/generated/docs.json')['pages']
        for record in index.values():
            for key in record.get('related',[])+record.get('functions',[]):
                self.assertIn(key,index)

    def test_config_isolation_and_limits(self):
        schema={'version':1,'rules':{'private':{'visibility':'server','kind':'string'}}}
        self.assertEqual(policy.lookup(schema,{'private':'secret'},'client','private',False),False)
        original={'nested':[1]}
        policy.lookup(schema,{},'client','x',original)['nested'].append(2)
        self.assertEqual(original,{'nested':[1]})
        for bad in (None,[],42):
            with self.assertRaises(SystemExit):
                policy.snapshot(schema,{'defaults':bad},'server')
        policy.portable('a'*65531)
        policy.portable([1]*1024)
        deep=0
        for _ in range(16):
            deep=[deep]
        policy.portable(deep)
        for bad in ([deep],'a'*65532,[1]*1025,float('nan'),2**53):
            with self.assertRaises(SystemExit):
                policy.portable(bad)

    def test_scenario_contract(self):
        api,_=c.compile_api(ROOT/'proposals/v1',source())
        result,calls,_=candidate.project(api)
        self.assertEqual(calls['Log.Info']['returnArity'],0)
        self.assertEqual(calls['Log.Write']['returnArity'],1)
        cases=c.read(BASE/'conformance/scenarios.json')
        for field,value in [('grants',[]),('script','Forma.Network.On()'),('state','bad')]:
            invalid=copy.deepcopy(cases)
            next(s for s in invalid if 'provider' in s['initial'])['initial']['provider'][field]=value
            with self.assertRaises(SystemExit):
                candidate.validate_cases(invalid,calls,result['capabilities'])

    def test_inventory_comparison(self):
        import subprocess
        import tempfile
        inventory=ROOT/'compatibility/native-inventory.json'
        command=[sys.executable,str(ROOT/'scripts/inventory.py'),'--check','--compare']
        subprocess.run(command+[str(inventory)],check=True)
        rows=c.read(inventory)
        rows['bindings']['Forma.Log.Info']['returns']='one'
        with tempfile.TemporaryDirectory() as directory:
            path=Path(directory)/'changed.json'
            path.write_text(json.dumps(rows),encoding='utf8')
            result=subprocess.run(command+[str(path)],capture_output=True)
            self.assertNotEqual(result.returncode,0)
            self.assertIn(b'Forma.Log.Info',result.stderr)

    @unittest.skipIf(sys.version_info < (3,11),"TOML parser requires Python 3.11")
    def test_candidate_packages(self):
        import tomllib
        def manifest(relative):
            return tomllib.loads((BASE/'examples'/relative).read_text(encoding='utf8'))
        experience=manifest('experience/experience.toml')
        self.assertEqual(experience['dependencies'],{'demo.shop':'^1.0.0'})
        self.assertEqual(experience['sources'],{'demo.catalog':'../catalog','demo.shop':'../shop'})
        self.assertEqual(manifest('shop/package.toml')['dependencies'],{'demo.catalog':'^1.0.0'})
        for package in ('catalog','shop'):
            self.assertEqual(manifest(package+'/package.toml')['package']['version'],'1.0.0')

    def test_nested_array_types(self):
        schema={'version':1,'rules':{'a':{'kind':'object','visibility':'public'}}}
        for mixed in ([1,False],['a',{}],[[{'deep':[1,'bad']}]],[[1,2.5]]):
            with self.assertRaises(SystemExit):
                policy.snapshot(schema,{'defaults':{'version':1,'values':{'a':{'items':mixed}}}},'client')
        policy.portable({'nested':[[1,2],['a','b']]})

    def test_exact_adapter_response(self):
        case=c.read(BASE/'conformance/scenarios.json')[0]
        actual=dict(case['expect'],id=case['id'],steps=['passed'])
        for value in (False,0.0,-1,'0',None):
            with self.assertRaises(SystemExit):
                scenarios.check_result(case,dict(actual,cleanup=dict(actual['cleanup'],jobs=value)))
        for bad in (None,[],dict(actual,extra=0),dict(actual,events=[{'log':1,'message':'hello'}]),
                    dict(actual,mutations=[]),dict(actual,cleanup={'jobs':0})):
            with self.assertRaises(SystemExit):
                scenarios.check_result(case,bad)

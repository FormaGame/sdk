import copy
import json
from pathlib import Path
import sys
import unittest

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
import contract as c
import policy
import scenarios

BASE=ROOT/'fixtures'


def source():
    return c.read(ROOT/'contract/v1/foundation.json')


class OperatorTests(unittest.TestCase):
    def setUp(self):
        self.host=c.read(BASE/'operator/security.json')

    def test_policy(self):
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
        case=c.read(ROOT/'contract/v1/conformance/scenarios.json')[0]
        actual=dict(case['expect'],id=case['id'],steps=['passed'])
        scenarios.check_result(case,actual)
        for bad in (dict(steps=[]),dict(id='wrong'),dict(cleanup={}),dict(events=[])):
            with self.assertRaises(SystemExit):
                scenarios.check_result(case,{**actual,**bad})

    def test_lua_checks(self):
        _,catalog=c.compile_api(ROOT/'contract/v1',source())
        self.assertEqual(c.references('local log = Forma.Log.Info\nlog("ok")',catalog),['Log.Info'])
        for source_text in ('local f = Forma.Unknown.X\nf()', 'local a,b = Forma.Config.Get("key")',
                            'Forma.Commands.Execute("a", {}, {})'):
            with self.assertRaises(SystemExit):
                c.references(source_text,catalog)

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
        api,_=c.compile_api(ROOT/'contract/v1',source())
        calls={ns+'.'+f['name']:f for ns,fs in api['namespaces'].items() for f in fs if ns+'.'+f['name'] in c.read(BASE/'working.json')}
        self.assertEqual(calls['Log.Info']['returnArity'],0)
        self.assertEqual(calls['Log.Write']['returnArity'],1)
        cases=c.read(ROOT/'contract/v1/conformance/scenarios.json')
        for field,value in [('grants',[]),('script','Forma.Network.On()'),('state','bad')]:
            invalid=copy.deepcopy(cases)
            next(s for s in invalid if 'provider' in s['initial'])['initial']['provider'][field]=value
            with self.assertRaises(SystemExit):
                scenarios.validate_cases(invalid,calls,api['capabilities'])

    def test_nested_array_types(self):
        schema={'version':1,'rules':{'a':{'kind':'object','visibility':'public'}}}
        for mixed in ([1,False],['a',{}],[[{'deep':[1,'bad']}]],[[1,2.5]]):
            with self.assertRaises(SystemExit):
                policy.snapshot(schema,{'defaults':{'version':1,'values':{'a':{'items':mixed}}}},'client')
        policy.portable({'nested':[[1,2],['a','b']]})

    def test_exact_adapter_response(self):
        case=c.read(ROOT/'contract/v1/conformance/scenarios.json')[0]
        actual=dict(case['expect'],id=case['id'],steps=['passed'])
        for value in (False,0.0,-1,'0',None):
            with self.assertRaises(SystemExit):
                scenarios.check_result(case,dict(actual,cleanup=dict(actual['cleanup'],jobs=value)))
        for bad in (None,[],dict(actual,extra=0),dict(actual,events=[{'log':1,'message':'hello'}]),
                    dict(actual,mutations=[]),dict(actual,cleanup={'jobs':0})):
            with self.assertRaises(SystemExit):
                scenarios.check_result(case,bad)

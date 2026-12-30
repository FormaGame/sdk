"""Synthetic verifier tests only. Never export a simulated observation as evidence."""
import sys
from copy import deepcopy
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
import integration as tool
import integration_lock as pins
import probes
import feedback


def profile(name):
    build=dict(revision='a'*40,buildId=name,binarySha256='b'*64)
    if name!='Mac-cli':
        build.update(unrealRevision='c'*40,runnerSha256='d'*64)
    if name=='Mac-network':
        build.update(peerBuild='Mac-native')
    return build


def simulated(lock,name,gate):
    meta=tool.identity(lock,name,gate)
    rows=[]
    for key in probes.selected(meta['producer']['adapter'],gate):
        row=probes.catalog()[key]
        actual=deepcopy(row['expected'])
        evidence=dict(test='synthetic',trace=['test only'],bound=True,executed=True,
                      cleanup=dict.fromkeys(probes.PHASES,0),role=row['role'],api=row['api'])
        if key.startswith('standalone.'):
            actual.update(id=key,steps=['passed']*len(row['stimulus']))
        if 'payloadType' in actual:
            evidence.update(emitted=probes.sample(actual['payloadType']),delivered=probes.sample(actual['payloadType']))
        if name=='Mac-network':
            evidence.update(client='Mac-native',server=name,session='local',clientTrace=['sent'],serverTrace=['received'])
        if name=='Mac-shipping':
            if key=='shipping/diagnostics':
                records=feedback.fixture()
                evidence.update(negotiated=feedback.PROFILE)
            else:
                cases=probes.read(ROOT/'fixtures/consent.json')
                messages=next(c['messages'] for c in cases if key=='shipping/'+c['id'])
                records=[dict(frame=m,sender='cli' if m['method'] in feedback.consent.REQUESTS else 'runtime')
                         for m in messages]
            for r in records:
                r['frame']['session']='a'*32
            evidence.update(frames=records,external=True,aliveAfterDisconnect=True)
        rows.append(dict(id=key,evidence=evidence,actual=actual))
    return dict(meta=meta,observations=rows)


class Integration(unittest.TestCase):
    def setUp(self):
        self.lock=pins.resolved({k:profile(k) for k in ['Mac-native','Mac-shipping','Mac-network']})
        self.run06=simulated(self.lock,'Mac-native','06')

    def test_untrusted_and_stale(self):
        with tempfile.TemporaryDirectory() as tmp:
            path=Path(tmp)/'evidence'
            path.write_bytes(pins.encode(self.run06))
            with self.assertRaises(SystemExit):
                pins.load_pinned(path,'0'*64)
            path.write_bytes(b'{"id":1,"id":2}')
            with self.assertRaises(SystemExit):
                pins.load_pinned(path,pins.file_hash(path))
        for key,value in [('contract','1'*64),('lock','0'*64),('build','Mac-network')]:
            result=deepcopy(self.run06)
            result['meta'][key]=value
            with self.assertRaises(SystemExit):
                tool.verify(self.lock,result)
        for key,value in [('buildId','stale'),('binarySha256','c'*64),('revision','d'*40)]:
            result=deepcopy(self.run06)
            result['meta']['producer'][key]=value
            with self.assertRaises(SystemExit):
                tool.verify(self.lock,result)

    def test_missing_duplicate_or_failed(self):
        for mutation in (lambda r:r.pop(),lambda r:r.append(r[0]),lambda r:r[0].update(evidence={}),
                         lambda r:r[1]['evidence'].update(trace=[]),lambda r:r[1]['evidence'].update(cleanup={})):
            result=deepcopy(self.run06)
            mutation(result['observations'])
            with self.assertRaises(SystemExit):
                tool.verify(self.lock,result)
        result=self.run06
        result['observations'][0]['actual']['cleanup']['jobs']=1
        result['observations'][1]['actual']['effects']='wrong order'
        result['observations'][2]['actual']['code']='ok'
        result['observations'][3]['evidence']['cleanup']['travel']=1
        result['observations'][4]['actual']['activeAfterFailure']='replacement'
        self.assertEqual(set(tool.verify(self.lock,result).values()),{'failed'})
        with self.assertRaises(SystemExit):
            tool.report(self.lock,[result,result])

    def test_profiles(self):
        for name,gate in [('Mac-native','06'),('Mac-native','10'),('Mac-network','10'),
                          ('Mac-shipping','06'),('Mac-shipping','10')]:
            result=simulated(self.lock,name,gate)
            self.assertEqual(set(tool.verify(self.lock,result).values()),{'passed'})
        result=simulated(self.lock,'Mac-network','10')
        result['observations'][0]['evidence']['server']='Mac-native'
        with self.assertRaises(SystemExit):
            tool.verify(self.lock,result)
        result=simulated(self.lock,'Mac-shipping','06')
        result['observations'][0]['evidence']['frames'][0]['frame']['session']='1'*32
        with self.assertRaises(SystemExit):
            tool.verify(self.lock,result)

    def test_bound_without_execution_is_not_success(self):
        result=self.run06
        row=result['observations'][1]
        row['evidence'].update(bound=True,executed=False)
        row['actual']={'blocked':'unavailable'}
        report=tool.report(self.lock,[result])
        self.assertFalse(report['releaseEligible'])
        self.assertEqual(report['counts']['passed'],4)
        self.assertEqual(len(report['cells']),679*3*10)
        self.assertTrue(any(g['id']==row['id'] and g['reason']=='unavailable' for g in report['gaps']))

    def test_event_payload_and_readback(self):
        result=simulated(self.lock,'Mac-native','10')
        rows=result['observations']
        rows[0]['actual']['readback']=-1
        rows[1]['actual']['writes']=1
        rows[2]['actual']['immutableChanges']=1
        rows[3]['evidence'].update(emitted={'zone':'gate','player':42},delivered={'zone':'gate','player':42})
        self.assertEqual(list(tool.verify(self.lock,result).values()).count('failed'),4)

    def test_lock(self):
        for k,v in [('trust','production'),('releaseEligible',True),('schema',True)]:
            with self.assertRaises(SystemExit):
                pins.validate_lock(dict(self.lock,**{k:v}))
        with self.assertRaises(SystemExit):
            pins.resolved({'Mac-network':profile('Mac-network')})
        with self.assertRaises(SystemExit):
            pins.resolved({'Mac-cli':profile('Mac-cli'),'Win64-cli':profile('Mac-cli')})
        with self.assertRaises(SystemExit):
            tool.identity(self.lock,'Win64-native','06')

    def test_adapter_binary_pin(self):
        with tempfile.TemporaryDirectory() as temp:
            binary=Path(temp)/'binary'
            runner=Path(temp)/'runner'
            binary.write_bytes(b'1')
            runner.write_bytes(b'2')
            spec=dict(profile('Mac-native'),binarySha256=pins.file_hash(binary),runnerSha256=pins.file_hash(runner))
            lock=pins.resolved({'Mac-native':spec})
            simulated_run=simulated(lock,'Mac-native','06')
            with patch.object(pins,'validate_assets'),patch.object(sys,'platform','darwin'),patch.object(tool.subprocess,'run') as run:
                run.return_value.stdout=pins.encode(simulated_run)
                self.assertEqual(tool.execute(lock,'Mac-native','06',None,binary,runner,None),simulated_run)
                binary.write_bytes(b'stale')
                with self.assertRaisesRegex(SystemExit,'Stale binary'):
                    tool.execute(lock,'Mac-native','06',None,binary,runner,None)
                run.assert_called_once()

    def test_artifact(self):
        (ROOT/'dist').mkdir(exist_ok=True)
        with tempfile.TemporaryDirectory(dir=ROOT/'dist') as temp:
            out=Path(temp)/'handoff'
            pins.artifact(out)
            folder=out/'internal/1.0.0'
            pins.validate_assets(folder)
            self.assertEqual((out/'fingerprint.sha256').read_text().strip(),pins.FP)
            self.assertEqual(pins.load_pinned(out/'integration.lock.json',pins.file_hash(out/'integration.lock.json')),pins.baseline())
            (folder/'manifest.json').write_bytes(b'{}')
            with self.assertRaises(SystemExit):
                pins.validate_assets(folder)

    def test_materialized_gates(self):
        for gate,suite in probes.GATES.items():
            data=probes.read(ROOT/'integration'/(gate+'.json'))
            expected={k:probes.catalog()[k] for ids in suite.values() for k in ids}
            self.assertEqual(data,dict(contract=pins.FP,gate=gate,profiles=probes.GATES,
                                       cleanup=probes.PHASES,rows=expected))

    def test_catalog(self):
        catalog=probes.catalog()
        self.assertEqual(len(probes.selected('native','all')),18266+52)
        self.assertEqual(len(probes.pure()),4254)
        for gate,suite in probes.GATES.items():
            for adapter,ids in suite.items():
                self.assertTrue(set(ids)<=set(probes.selected(adapter,'all')))
        for item in catalog.values():
            self.assertTrue(all(item[k] for k in ('setup','stimulus','expected','cleanup','owner')))

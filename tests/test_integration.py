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
    if not name.endswith('-cli'):
        build.update(engine=dict(distribution='source',version='5.8.4',changelist=0,metadata='local-source'),unrealRevision='c'*40,runnerSha256='d'*64)
    if name.endswith('-network'):
        build.update(peerBuild=name.replace('-network','-native'))
    return build


def simulated(lock,name,gate):
    meta=tool.identity(lock,name,gate)
    adapter=meta['producer']['adapter']
    rows=[]
    for key in probes.selected(adapter,gate):
        row=probes.catalog()[key]
        actual=deepcopy(row['expected'])
        if adapter=='cli':
            evidence=dict(command=tool.CLI_ARGS[key],stdout='a'*64,stderr='b'*64,exitCode=0)
            rows.append(dict(id=key,evidence=evidence,actual=actual))
            continue
        evidence=dict(test='synthetic',trace=['test only'],bound=True,executed=True,
                      cleanup=dict.fromkeys(probes.PHASES,0),role=row['role'],api=row['api'])
        if key.startswith('standalone.'):
            actual.update(id=key,steps=['passed']*len(row['stimulus']))
        if 'payloadType' in actual:
            evidence.update(emitted=probes.sample(actual['payloadType']),delivered=probes.sample(actual['payloadType']))
        if adapter=='network':
            evidence.update(client=meta['peer']['buildId'],server=name,session='local',clientTrace=['sent'],serverTrace=['received'])
        if adapter=='shipping':
            if key=='shipping/diagnostics':
                records=feedback.fixture()
                evidence.update(negotiated=feedback.PROFILE)
            else:
                cases=probes.read(ROOT/'fixtures/consent.json')
                messages=next(c['messages'] for c in cases if key=='shipping/'+c['id'])
                records=[dict(frame=m,sender='cli' if m['method'] in feedback.consent.REQUESTS else 'runtime')
                         for m in messages]
            for r in records:
                r['frame']['session']=pins.package.digest(key.encode())[:32]
            evidence.update(seconds=121,frames=records,external=True,aliveAfterDisconnect=True)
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
        result=deepcopy(self.run06)
        by_id={o['id']:o for o in result['observations']}
        by_id['standalone.001']['actual']['cleanup']['jobs']=1
        by_id['case/core-01/standalone']['actual']['effects']='wrong order'
        by_id['binding/Events.On/standalone/deny/events.subscribe']['actual']['code']='ok'
        by_id['binding/Resources.OnStop/standalone/generation']['evidence']['cleanup']['travel']=1
        by_id['scenario/Events.On/standalone/reload']['actual']['staleDeliveries']=1
        outcomes=tool.verify(self.lock,result)
        for failed_id in ['standalone.001','case/core-01/standalone',
                          'binding/Events.On/standalone/deny/events.subscribe',
                          'binding/Resources.OnStop/standalone/generation',
                          'scenario/Events.On/standalone/reload']:
            self.assertEqual(outcomes[failed_id],'failed')
        with self.assertRaises(SystemExit):
            tool.report(self.lock,[result,result])

    def test_profiles(self):
        for name,gate in [('Mac-native','06'),('Mac-native','10'),('Mac-native','22'),
                          ('Mac-network','22'),('Mac-shipping','06'),('Mac-shipping','10')]:
            result=simulated(self.lock,name,gate)
            self.assertEqual(set(tool.verify(self.lock,result).values()),{'passed'})
        result=simulated(self.lock,'Mac-network','22')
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
        self.assertEqual(report['counts']['passed'],len(probes.GATES['06']['native'])-1)
        self.assertEqual(len(report['cells']),679*3*10)
        self.assertTrue(any(g['id']==row['id'] and g['reason']=='unavailable' for g in report['gaps']))

    def test_event_payload_and_readback(self):
        result=simulated(self.lock,'Mac-native','22')
        by_id={o['id']:o for o in result['observations']}
        by_id['property/VehicleHandling.engineTorque/server/accept']['actual']['readback']=-1
        by_id['property/VehicleHandling.engineTorque/server/reject']['actual']['writes']=1
        by_id['target/forma.hooks.character.spawn/Hooks.Before/server']['actual']['immutableChanges']=1
        by_id['target/forma.events.zone.entered/NativeEvents.Subscribe/server']['evidence'].update(
            emitted={'zone':'gate','player':42},delivered={'zone':'gate','player':42})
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
            with patch.object(pins.package,'git',return_value=lock['sdk']['revision']), patch.object(pins,'validate_assets'),patch.object(sys,'platform','darwin'),patch.object(tool.subprocess,'run') as run:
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
            for sidecar in ('diagnostics.md','diagnostics.schema.json','diagnostics.exchange.json',
                            'clarifications.md','clarifications.exchange.json'):
                self.assertTrue((out/sidecar).is_file(),sidecar)
            (folder/'manifest.json').write_bytes(b'{}')
            with self.assertRaises(SystemExit):
                pins.validate_assets(folder)

    def test_materialized_gates(self):
        for gate,suite in probes.GATES.items():
            data=probes.read(ROOT/'integration'/(gate+'.json'))
            expected={k:probes.catalog()[k] for ids in suite.values() for k in ids}
            policy=dict(probes.POLICIES[gate],
                        blockedRoles=[r for r in probes.ROLES if r not in probes.POLICIES[gate]['roles']])
            self.assertEqual(data,dict(contract=pins.FP,gate=gate,policy=policy,profiles=probes.GATES,
                                       cleanup=probes.PHASES,rows=expected))

    def test_gate_dependency_validation(self):
        catalog=probes.catalog()
        probes.validate_gates(catalog)
        self.assertIn('WP-15',probes.probe_dependencies(catalog['target/forma.slots.hud/Features.Register/standalone']))
        self.assertIn('WP-12',probes.probe_dependencies(catalog['property/VehicleHandling.engineTorque/server/accept']))
        self.assertIn('WP-11',probes.probe_dependencies(catalog['property/VehicleHandling.engineTorque/server/accept']))
        self.assertEqual(probes.probe_dependencies(catalog['case/core-01/standalone']),['WP-01'])
        # Gate 06 must reject WP-02 / WP-15 Features.Register, diagnostics, and client/server roles.
        for bad_gate,adapter,probe_id in [
            ('06','native','target/forma.slots.hud/Features.Register/standalone'),
            ('06','native','target/forma.slots.controller/Features.Register/standalone'),
            ('06','shipping','shipping/diagnostics'),
            ('10','native','target/forma.slots.hud/Features.Register/standalone'),
            ('10','native','property/VehicleHandling.engineTorque/server/accept'),
            ('10','native','target/forma.hooks.character.spawn/Hooks.Before/server'),
            ('10','native','target/forma.events.zone.entered/NativeEvents.Subscribe/server'),
            ('10','network','binding/Network.Request/client/completion'),
        ]:
            mutated=deepcopy(probes.GATES)
            mutated[bad_gate].setdefault(adapter,[]).append(probe_id)
            with self.subTest(bad_gate=bad_gate,probe_id=probe_id),self.assertRaises(SystemExit):
                probes.validate_gates(catalog,mutated,probes.POLICIES)
        # Non-monotonic work package sequence or release acceptance on a partial gate must fail.
        bad_policies=deepcopy(probes.POLICIES)
        bad_policies['06']['releaseAcceptance']=True
        with self.assertRaises(SystemExit):
            probes.validate_gates(catalog,probes.GATES,bad_policies)
        bad_policies=deepcopy(probes.POLICIES)
        bad_policies['10']['workPackages']=['WP-02']
        with self.assertRaises(SystemExit):
            probes.validate_gates(catalog,probes.GATES,bad_policies)

    def test_standalone_milestone_keeps_client_and_server_blocked(self):
        standalone_builds=[p+'-'+k for p in ('Mac','Win64') for k in ('cli','native','shipping')]
        lock=pins.resolved({b:profile(b) for b in standalone_builds})
        results=[simulated(lock,b,'06') for b in standalone_builds]
        report=tool.report(lock,results)
        self.assertFalse(report['releaseEligible'])
        m06=report['milestones']['06']
        self.assertTrue(m06['passed'])
        self.assertEqual(m06['scope'],'milestone')
        self.assertFalse(m06['releaseAcceptance'])
        self.assertEqual(m06['byRole']['standalone']['status'],'passed')
        self.assertEqual(m06['byRole']['client']['status'],'blocked')
        self.assertEqual(m06['byRole']['server']['status'],'blocked')
        self.assertEqual(report['roles']['client']['status'],'blocked')
        self.assertEqual(report['roles']['server']['status'],'blocked')
        self.assertGreater(report['counts']['blocked'],0)
        # Single-platform Win64 submission passes Win64 milestone while Mac and client/server stay blocked.
        win_results=[r for r in results if r['meta']['build'].startswith('Win64-')]
        win_report=tool.report(lock,win_results)
        self.assertTrue(win_report['milestones']['06']['byPlatform']['Win64']['verified'])
        self.assertFalse(win_report['milestones']['06']['byPlatform']['Mac']['verified'])
        self.assertFalse(win_report['milestones']['06']['passed'])
        self.assertEqual(win_report['roles']['client']['status'],'blocked')
        self.assertEqual(win_report['roles']['server']['status'],'blocked')

    def test_catalog(self):
        catalog=probes.catalog()
        self.assertEqual(len(probes.selected('native','all')),18266+52)
        self.assertEqual(len(probes.pure()),4254)
        # All moved probes remain enforced in Gate 22 and in the full conformance catalog.
        gate22_all={k for ids in probes.GATES['22'].values() for k in ids}
        for moved in [
            'target/forma.slots.hud/Features.Register/standalone',
            'target/forma.slots.hud/Features.Register/standalone/deny/hud.control',
            'property/VehicleHandling.engineTorque/server/accept',
            'property/VehicleHandling.engineTorque/server/reject',
            'target/forma.hooks.character.spawn/Hooks.Before/server',
            'target/forma.events.zone.entered/NativeEvents.Subscribe/server',
            'binding/Network.Request/client/completion',
            'binding/Network.Request/client/cancel',
            'binding/Network.Request/client/deny/network.client',
        ]:
            self.assertIn(moved,gate22_all)
            self.assertIn(moved,catalog)
        for gate,suite in probes.GATES.items():
            for adapter,ids in suite.items():
                self.assertTrue(set(ids)<=set(probes.selected(adapter,'all')))
        for item in catalog.values():
            self.assertTrue(all(item[k] for k in ('setup','stimulus','expected','cleanup','owner')))

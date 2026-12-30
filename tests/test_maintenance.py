"""Synthetic Windows transcripts and scheduling tests. Never producer evidence."""
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch
from types import SimpleNamespace

from test_integration import tool, pins, profile, probes, simulated, ROOT
import preflight
import shipping


class Maintenance(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.profiles=json.loads((ROOT/'integration/windows06.json').read_text())
        cls.lock=pins.resolved(cls.profiles,True)
        cls.name='Win64-shipping'
        cls.result=simulated(cls.lock,cls.name,'06')
        for row in cls.result['observations']:
            ev=row['evidence']
            ev.update(recordSha256=pins.package.digest(row['id'].encode()),shutdown=[])
            if row['id'] in ('shipping/reload','shipping/rollback'):
                for sender,method in [('cli','session.stop'),('runtime','session.stopped')]:
                    seq=1+sum(r['sender']==sender for r in ev['frames'])
                    ev['shutdown'].append(dict(sender=sender,frame=dict(v=2,seq=seq,method=method,body={},
                        session=ev['frames'][0]['frame']['session'])))
        cls.ids=probes.GATES['06']['shipping']

    def test_portable_archive(self):
        archive=pins.package.archive(pins.package.files())
        self.assertEqual((ROOT/'integration/archive.sha256').read_text().strip(),
                         pins.package.digest(archive)+'  forma-sdk-1.0.0.zip')

    def test_s1_scheduler(self):
        now=[0]
        timeouts=[]
        def run(args,input,timeout,**kw):
            request=json.loads(input)
            key,=request['probes']
            timeouts.append(timeout)
            now[0]+=90+120+30+15+15
            self.assertGreater(timeout,270)
            return SimpleNamespace(stdout=pins.encode(dict(meta=request['meta'],observations=[
                next(r for r in self.result['observations'] if r['id']==key['id'])])))
        with patch.object(shipping.time,'monotonic',side_effect=lambda:now[0]),patch.object(shipping.subprocess,'run',run):
            rows=shipping.dispatch([],self.result['meta'],self.ids,probes.catalog(),[],None,{})
            self.assertEqual(len(timeouts),7)
            self.assertEqual(set(tool.verify(self.lock,dict(self.result,observations=rows)).values()),{'passed'})
        with patch.object(shipping.time,'monotonic',side_effect=[0,99999]),self.assertRaises(SystemExit):
            shipping.dispatch([],self.result['meta'],self.ids,probes.catalog(),[],None,{})

    def test_s2_engine(self):
        for changes in [dict(unrealRevision='0'*40),dict(engine={'version':'5.8.4'}),
                        dict(engine=dict(self.profiles[self.name]['engine'],changelist=123)),
                        dict(runnerSha256=None)]:
            with self.assertRaises(SystemExit):
                pins.resolved({self.name:dict(self.profiles[self.name],**changes)})
        for key in ['revision','binarySha256','runnerSha256','receiptSha256','patchSha256']:
            with self.assertRaises(SystemExit):
                pins.resolved(dict(self.profiles,**{self.name:dict(self.profiles[self.name],**{key:'0'*64})}),True)
        entries={k:profile(k) for k in ('Win64-native','Win64-network')}
        pins.resolved(entries)
        entries['Win64-network']['engine']['metadata']='different'
        with self.assertRaises(SystemExit):
            pins.resolved(entries)

    def test_s3_replay(self):
        with self.assertRaises(SystemExit):
            tool.identity(self.lock,self.name,'10')
        report=tool.report(self.lock,[self.result])
        w=report['milestones']['06']['byPlatform']['Win64']
        self.assertEqual((w['passed'],w['blocked'],w['partial'],w['reasons']),(7,14,True,{'missing evidence':14}))
        self.assertFalse(report['releaseEligible'])
        self.assertEqual(report['milestones']['06']['byPlatform']['Mac']['reasons'],{'missing producer':21})
        self.assertFalse(report['milestones']['22']['passed'])
        runs=[self.result]+[simulated(self.lock,'Win64-'+k,'06') for k in ['native','cli']]
        full=tool.report(self.lock,runs)
        self.assertEqual(full['milestones']['06']['byPlatform']['Win64']['passed'],21)
        self.assertFalse(full['fullConformanceVerified'])
        with self.assertRaises(SystemExit):
            tool.verify(self.lock,simulated(self.lock,self.name,'06'))
        with self.assertRaises(SystemExit):
            tool.verify(pins.resolved(self.profiles),self.result)

    def test_other_milestones(self):
        for gate,n in [('10',6),('22',10)]:
            names=['Win64-'+a for a in probes.GATES[gate]]
            lock=pins.resolved({name:profile(name) for name in names})
            results=[simulated(lock,name,gate) for name in names]
            data=tool.report(lock,results)
            summary=data['milestones'][gate]['byPlatform']['Win64']
            self.assertTrue(summary['verified'])
            self.assertEqual(summary['passed'],n)
            self.assertFalse(data['fullConformanceVerified'])
            self.assertFalse(data['releaseEligible'])

    def test_s4_missing_tools(self):
        with patch.object(preflight.shutil,'which',return_value=None):
            with self.assertRaisesRegex(SystemExit,'node'):
                pins.package.crypto('fixture',b'')
            with self.assertRaisesRegex(SystemExit,'git'):
                pins.package.git('rev-parse','HEAD')

    def test_external(self):
        b=self.lock['builds'][self.name]
        binary=Path('Forma-Win64-Shipping.exe')
        with tempfile.TemporaryDirectory() as td:
            folder=Path(td)
            def collect(pin=None):
                sha=pin or shipping.inventory(shipping.files(folder,self.ids))
                return shipping.read(folder,sha,self.ids,binary,b)
            for row in self.result['observations']:
                key=row['id'].split('/')[1]
                frames=row['evidence']['frames']+row['evidence']['shutdown']
                (folder/(key+'.json')).write_bytes(pins.encode(dict(program=binary.name,sha256=b['binarySha256'],
                    seconds=121,aliveAfterDisconnect=True,frames=frames)))
            rows=collect()
            self.assertEqual(set(tool.verify(self.lock,dict(self.result,observations=rows)).values()),{'passed'})
            path=folder/'timeout.json'
            doc=json.loads(path.read_bytes())
            with self.assertRaises(SystemExit):
                collect('0'*64)
            for update in [dict(seconds=119),dict(sha256='0'*64),dict(aliveAfterDisconnect=False),
                           dict(frames=doc['frames']*2),dict(program='other.exe')]:
                path.write_bytes(pins.encode(dict(doc,**update)))
                with self.assertRaises(SystemExit):
                    collect()
            path.unlink()
            with self.assertRaises(SystemExit):
                collect()

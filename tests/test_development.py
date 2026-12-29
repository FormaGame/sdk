"""Wire fixtures run without a socket or a game binary."""
import copy
from pathlib import Path
import struct
import sys
import unittest

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
import development as dev


class SessionTests(unittest.TestCase):
    def setUp(self):
        self.messages=dev.read(dev.BASE/'exchange.json')

    def test_contract(self):
        self.assertEqual(dev.dump(dev.schema()).encode(),(dev.BASE/'message.schema.json').read_bytes())
        self.assertEqual(len(dev.RULES),53)
        dev.check_exchange(self.messages)
        for msg in self.messages:
            origin='cli' if msg['kind']=='request' else 'runtime'
            self.assertEqual(dev.decode(dev.frame(msg),origin),msg)
            with self.assertRaises(SystemExit):
                dev.decode(dev.frame(msg),'runtime' if origin=='cli' else 'cli')

    def test_negotiation(self):
        hello=self.messages[0]['body']
        for case in dev.read(dev.BASE/'fixtures.json'):
            body=dict(hello,versions=case['versions'],contract=case['contract'])
            if case.get('differentLock'):
                body['lock']='0'*64
            result=dev.negotiate(body,hello['contract'],hello['lock'],case.get('consent',True))
            self.assertEqual(result,case['result'],case)
        req,res,event=self.messages[:3]
        req['body']['versions']=[2]
        with self.assertRaises(SystemExit):
            dev.check_exchange(self.messages)
        error=dict(code='unsupported_version',message='No common version')
        dev.check_exchange([req,dict(res,kind='error',body=error),
                            dict(event,method='session.rejected',body=error)])

    def test_cancel_order(self):
        hello,ack,ready,req,res,_,stop,stopped,closed=self.messages
        cancel=dict(req,id=3,method='session.cancel',body={'request':2})
        aborted=dict(res,kind='error',body={'code':'cancelled','message':'Cancelled'})
        accepted=dict(res,id=3,method='session.cancel',body={'accepted':True})
        transcript=[hello,ack,ready,req,cancel,aborted,accepted,dict(stop,id=4),
                    dict(stopped,id=4),dict(closed,seq=2)]
        dev.check_exchange(transcript)
        transcript[5:7]=[accepted,aborted]
        with self.assertRaises(SystemExit):
            dev.check_exchange(transcript)

    def test_all_variants(self):
        def sample(rule):
            if 'const' in rule:
                return rule['const']
            if rule['type']=='object':
                return {k:sample(v) for k,v in rule['properties'].items()}
            if rule['type']=='array':
                return [sample(rule['items'])]
            if 'enum' in rule:
                return rule['enum'][0]
            if rule['type']=='integer':
                return rule['minimum']
            if rule['type']=='boolean':
                return True
            if rule is dev.PKG:
                return 'demo.app'
            if rule is dev.V:
                return '0.1.0'
            return 'a'*rule['maxLength']
        for (kind,method),rule in dev.RULES.items():
            msg=sample(rule)
            direction='cli' if kind=='request' else 'runtime'
            self.assertEqual(dev.decode(dev.frame(msg),direction),msg)
            msg['body']['exec']='forbidden'
            with self.subTest(method=method,kind=kind),self.assertRaises(SystemExit):
                dev.decode(dev.frame(msg),direction)

    def test_bad_frames(self):
        msg=self.messages[3]
        raw=dev.frame(msg)
        dup=b'{"v":1,'+raw[5:]
        bad=[b'',raw[:-1],raw+b' ',raw+raw,struct.pack('<I',len(dup))+dup,
             dev.frame(dict(msg,v=True)),dev.frame(dict(msg,id=1.5)),dev.frame(dict(msg,path='/')),
             dev.frame(dict(msg,method='shell')),dev.frame(dict(msg,session='0'*66000))]
        for resource in ('a.con','a.aux','a.'+'b'*64,'../outside','a.b\0'):
            bad.append(dev.frame(dict(msg,body=dict(msg['body'],resource=resource))))
        for data in bad:
            with self.assertRaises(SystemExit):
                dev.decode(data,'cli')
        with self.assertRaises(UnicodeDecodeError):
            dev.decode(b'\x01\x00\x00\x00\xff','cli')

    def test_exchange_failures(self):
        for i,key,value in [(1,'id',7),(2,'seq',2),(3,'session','1'*32),(3,'id',1),
                            (4,'generation',1),(4,'checksum','0'*64),(5,'generation',4)]:
            data=copy.deepcopy(self.messages)
            (data[i] if key in data[i] else data[i]['body'])[key]=value
            with self.subTest(key=key),self.assertRaises(SystemExit):
                dev.check_exchange(data)
        with self.assertRaises(SystemExit):
            dev.check_exchange(self.messages[:-1])

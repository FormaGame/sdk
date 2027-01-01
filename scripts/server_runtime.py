"""Executable server reference transitions. No host privileges or process control."""
from copy import deepcopy
import json
import struct
import package

from contract import require
from server import RULES, FP, order, policy, schema

STATE=RULES['state']


class Store:
    """One authority-owned session/resource/generation. Resource comes from VM ownership."""
    def __init__(self,session,resource,generation):
        self.owner=(session,resource,generation)
        self.revision=0
        self.live={}
        self.pending={}
        self.peers={}
        self.running=True

    def view(self,peer):
        require(self.running and peer in self.peers,'permission_denied')
        player,instance=self.peers[peer]
        return deepcopy({a:v for a,v in self.live.items() if a[0]!='server'
                         and (a[0]!='player' or a[1]==player)
                         and (a[0] not in ('instance','resource') or a[1]==instance)})

    def join(self,peer,player,instance='main'):
        require(self.running and peer not in self.peers and
                all(p!=player for p,_ in self.peers.values()),'conflict')
        self.peers[peer]=(player,instance)
        return self.revision,self.view(peer)

    def leave(self,peer):
        player,_=self.peers.pop(peer)
        self.ack(peer,self.revision)
        for address in list(self.live):
            if address[:2]==('player',player):
                del self.live[address]
                self.revision+=1

    def ack(self,peer,through):
        require(0<=through<=self.revision,'invalid_arguments')
        for rev in list(self.pending):
            if rev<=through:
                self.pending[rev].discard(peer)
                if not self.pending[rev]:
                    del self.pending[rev]

    def commit(self,owner,changes,*,role='server',granted=True):
        require(self.running,'resource_stopping')
        require(role in ('server','standalone'),'unsupported_environment')
        require(self.owner==owner and granted,'permission_denied')
        require(1<=len(changes)<=STATE['batch'] and len({a for a,_,_ in changes})==len(changes),'invalid_arguments')
        require(self.revision+len(changes)<=2**53-1,'quota_exceeded')
        staged=self.live.copy()
        deletions={}
        for index,(addr,expected,value) in enumerate(changes,1):
            scope,subject,key=addr
            require(scope in STATE['visibility'],'invalid_arguments')
            require(STATE['visibility'][scope]!='unavailable','unavailable')
            schema.validate(schema.KEY,key)
            if scope=='player':
                require(any(p==subject for p,_ in self.peers.values()),'unavailable')
            elif scope in ('resource','instance'):
                require(subject=='main' or any(i==subject for _,i in self.peers.values()),'unavailable')
            else:
                require(not subject,'invalid_arguments')
            prior=self.live.get(addr,(0,None))[0]
            if value is None:
                require(scope=='resource' and len(changes)==1 and expected is not None,'invalid_arguments')
                require(prior,'missing_key')
            require(expected is None or type(expected) is int and expected==prior,'conflict')
            revision=self.revision+index
            if value is None:
                del staged[addr]
                interested={peer for peer,(_,instance) in self.peers.items() if instance==subject}
                if interested:
                    deletions[revision]=interested
            else:
                policy.portable(value)
                require(size(value)<=STATE['valueBytes'],'quota_exceeded')
                staged[addr]=(revision,deepcopy(value))
        require(len(staged)<=STATE['keys'] and sum(size(v) for _,v in staged.values())<=STATE['bytes'],'quota_exceeded')
        self.live=staged
        self.revision+=len(changes)
        self.pending.update(deletions)
        # A laggard may never retain an unbounded revision history.
        dropped=set()
        while len(self.pending)>STATE['pendingDeletes']:
            laggards=self.pending[min(self.pending)].copy()
            for peer in laggards:
                dropped.add(peer)
                self.leave(peer)
        return dropped

    def stop(self):
        self.running=False
        self.live.clear()
        self.peers.clear()
        self.pending.clear()


def size(value):
    return len(json.dumps(value,ensure_ascii=False,separators=(',',':'),allow_nan=False).encode())


class Replica:
    """Applies complete ordered, audience-filtered deltas after an atomic baseline."""
    def __init__(self,owner,connection,baseline):
        self.stream=(owner,connection)
        self.through,self.values=deepcopy(baseline)

    def apply(self,stream,revision,updates):
        if self.stream!=stream or revision<=self.through:
            return False
        next_values=self.values.copy()
        for key,value in updates.items():
            if value is None:
                next_values.pop(key,None)
            else:
                next_values[key]=deepcopy(value)
        self.values=next_values
        self.through=revision
        return True


class Lifecycle:
    def __init__(self,graph):
        self.graph=graph
        self.sequence=order(graph,graph)
        self.generation=dict.fromkeys(graph,0)
        self.owned={}

    def action(self,action,name=None,*,expected=None,connected=False,change='script',fail=None):
        require(action in RULES['lifecycle'],'unsupported')
        if action=='refresh':
            order(self.graph,self.graph)
            return []
        require(name in self.graph,'not_found')
        require(expected in (None,self.generation[name]),'conflict')
        if action=='reload':
            require(not connected and change=='script','restart_required')
        affected={name}
        for key in self.sequence:
            if key in self.owned and affected.intersection(self.graph[key]):
                affected.add(key)
        actions=[]
        staged=self.owned.copy()
        generations=self.generation.copy()
        if action in ('stop','restart','reload'):
            for key in reversed(self.sequence):
                if key in affected and key in staged:
                    del staged[key]
                    actions.append(('stop',key))
        if action!='stop':
            for key in order(self.graph,affected):
                if key in staged:
                    continue
                require(key!=fail,'reload_failed' if action=='reload' else 'dependency_failed')
                generations[key]+=1
                staged[key]=dict(tasks=set(),events=set(),state={},registrations=set())
                actions.append(('start',key))
        for key,previous in self.owned.items():
            if staged.get(key) is not previous:
                for bucket in previous.values():
                    bucket.clear()
        self.owned,self.generation=staged,generations
        return actions

    def register(self,name,key):
        entries=self.owned[name]['registrations']
        require(key not in entries,'duplicate_registration')
        entries.add(key)


def decode(frame):
    require(4<len(frame)<=RULES['control']['maxFrameBytes']+4 and
            struct.unpack('<I',frame[:4])[0]==len(frame)-4,'invalid_request')
    value=package.parse(frame[4:])
    schema.validate(schema.SCHEMAS['control'],value)
    return value


def supervised_peer(discovery,profile,build,child_pid,peer_pid,*,same_process,owner_verified,previous=None):
    """OS observations come from the supervisor, never from a wire message."""
    schema.validate(schema.DISCOVERY,discovery)
    require(same_process is True and owner_verified is True and
            discovery['pid']==child_pid==peer_pid,'unauthorized')
    require(discovery['profile']==profile and discovery['buildId']==build and
            discovery['fingerprint']==FP and 1 in discovery['protocols'],'incompatible')
    if previous is not None:
        require(all(discovery[k]!=previous[k] for k in ('instance','endpoint')),'conflict')
    return discovery['instance']


class Control:
    """An authenticated transport provides peer identity. A JSON field never authenticates."""
    def __init__(self,discovery,authenticated,allowed):
        schema.validate(schema.DISCOVERY,discovery)
        require(authenticated,'unauthorized')
        require(discovery['fingerprint']==FP and 1 in discovery['protocols'],'incompatible')
        self.instance=discovery['instance']
        self.allowed=set(allowed)
        self.last=0
        self.pending=None
        self.methods=None
        self.draining=False
        self.closed=False
        self.close_after_reply=False

    def close(self):
        self.pending=None
        self.closed=True

    def overlap(self,msg=None):
        # No response is possible when the transport cannot read the second header.
        require(self.pending is not None,'invalid_request')
        first=self.pending[0]
        if msg is None:
            self.close()
            return None
        self.close_after_reply=True
        schema.validate(schema.SCHEMAS['control'],msg)
        require(msg['instance']==self.instance and msg['kind']=='request' and msg['id']>first['id'],'invalid_request')
        return dict(v=1,instance=self.instance,method=msg['method'],id=msg['id'],kind='error',code='busy')

    def request(self,msg,now):
        require(not self.closed,'invalid_request')
        require(self.pending is None,'busy')
        require(msg.get('method') in schema.OPS,'unsupported')
        schema.validate(schema.SCHEMAS['control'],msg)
        require(size(msg)<=65536 and msg['kind']=='request' and msg['instance']==self.instance and
                msg['id']>self.last,'invalid_request')
        method=msg['method']
        self.last=msg['id']
        if method=='hello':
            require(self.methods is None,'conflict')
            require(1 in msg['body']['versions'],'unsupported_version')
            require(msg['body']['fingerprint']==FP,'incompatible')
        else:
            require(self.methods is not None,'unauthorized')
            require(method in self.methods,'unsupported')
            require(method in self.allowed,'unauthorized')
        require(not self.draining or method in ('health','readiness','status','logs.read','stats'),'busy')
        if method in schema.ADMISSION_OPS and 'reason' in msg['body']:
            require(msg['body']['reason'].strip(),'invalid_request')
        self.pending=(deepcopy(msg),now+msg['timeoutMs'])

    def expire(self,now):
        if self.pending and now>=self.pending[1]:
            self.close()
            return 'timeout'
        return None

    def response(self,msg,now):
        try:
            result=self._receive(msg,now)
            if self.close_after_reply:
                self.close()
            return result
        except (SystemExit,ValueError,TypeError):
            self.close()
            raise

    def _receive(self,msg,now):
        require(self.pending is not None,'invalid_request')
        request,deadline=self.pending
        self.pending=None
        require(now<deadline,'timeout')
        schema.validate(schema.SCHEMAS['control'],msg)
        require(size(msg)<=65536 and msg['kind']!='request' and all(
            msg[k]==request[k] for k in ('v','instance','method','id')),'invalid_request')
        if msg['kind']=='error':
            self.close()
            return msg['code']
        method=msg['method']
        body=msg['body']
        if method=='hello':
            require(set(body['methods'])<=schema.OPS.keys(),'unsupported')
            methods=set(body['methods'])
            extra=methods.intersection(schema.ADMISSION_OPS)
            require(not extra or ('admission.1' in request['body'].get('extensions',[]) and
                                  'admission.capabilities' in extra),'unsupported')
            self.methods=methods
        elif method in schema.ADMISSION_OPS:
            from admission import check_reply
            check_reply(method,request['body'],body,self.methods)
        elif method in ('restart','shutdown'):
            self.draining=True
        elif method=='readiness':
            require(body['ready']==(body['state']=='ready'),'invalid_request')
        elif method=='status':
            require(body['players']<=body['capacity'],'invalid_request')
        elif method=='players.list':
            for key in ('player','connection'):
                require(len({r[key] for r in body['players']})==len(body['players']),'invalid_request')
        elif method=='resources.list':
            require(len({r['resource'] for r in body['resources']})==len(body['resources']),'invalid_request')
        elif method=='config.validate':
            require(body['valid']==(not body['issues']),'invalid_request')
        elif method=='logs.read':
            after=request['body']['after']
            for row in body['records']:
                require(row['sequence']>after,'invalid_request')
                after=row['sequence']
        return 'ok'

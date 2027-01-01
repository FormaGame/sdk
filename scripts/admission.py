"""Server-authority conformance model. Clocks, authenticated peers and grants are host inputs."""
from copy import deepcopy
from threading import RLock
import ipaddress
import re

from contract import require
import package
import server_schema as s


def identity(doc,registry,required=None,available=True):
    """Only the trusted build selects a verifier. No discovery from profile URLs."""
    s.validate(s.PROVIDERS,registry)
    for provider in registry['providers'].values():
        require(provider['audience'].strip(),'invalid audience')
        for url in (provider['issuer'],provider['keys']):
            host=url.split('/')[2]
            require(all(re.fullmatch(r'[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?',label)
                        for label in host.split('.')) and
                    not any(part in ('.','..') for part in url.split('/')[3:]),'invalid provider origin')
    chosen=doc.get('identity',{'mode':'verified','provider':required} if required else {'mode':'development'})
    s.validate(s.IDENTITY,chosen)
    a=doc['admission']
    if chosen['mode']=='verified':
        require(chosen['provider']==required and required in registry['providers'] and available is True,
                'authentication_unavailable')
        return 'verified'
    require(required is None and doc['visibility']!='public' and not a.get('graceSeconds') and
            (ipaddress.ip_address(doc['bind']).is_loopback or
             not (a['priority'] or a['reserved'] or a['mode']=='whitelist')),'identity_required')
    return 'development'


def active(doc,profile,now):
    s.validate(s.MODERATION,doc)
    require(doc['profile']==profile and doc['generation']==len(doc['records']),'corrupt moderation')
    seen=set()
    bans={}
    previous=0
    for row in doc['records']:
        player=row['player']
        at,end=row['atMs'],row['untilMs']
        require(previous<=at<=now and row['id'] not in seen and row['reason'].strip(),'corrupt moderation')
        previous=at
        seen.add(row['id'])
        if row['action']=='ban':
            require(not end or at<end<=at+3155760000000,'corrupt moderation')
            bans[player]=row
        else:
            require(end==0,'corrupt moderation')
            if row['action']=='unban':
                prior=bans.pop(player,None)
                require(prior and (not prior['untilMs'] or prior['untilMs']>at),'corrupt moderation')
    return {k:v for k,v in bans.items() if not v['untilMs'] or now<v['untilMs']}


class Ledger:
    """Native owns the profile lease. Persist the candidate before publishing a new generation."""
    def __init__(self,profile,raw,now,persist,*,initialize=False):
        self.profile=profile
        self.lock=RLock()
        self.persist=persist
        require((raw is None and initialize is True) or
                (isinstance(raw,bytes) and 0<len(raw)<=32*package.MIB),'corrupt moderation')
        self.doc=(package.parse(raw) if raw is not None else
                  dict(version=1,profile=profile,generation=0,records=[]))
        active(self.doc,profile,now)

    def append(self,expected,row,now):
        with self.lock:
            require(expected==self.doc['generation'],'conflict')
            require(row['atMs']==now,'invalid_request')
            if row['action']=='unban':
                require(row['player'] in active(self.doc,self.profile,now),'not_found')
            candidate=dict(self.doc,generation=expected+1,records=self.doc['records']+[deepcopy(row)])
            active(candidate,self.profile,now)
            data=package.encode(candidate)
            require(len(data)<=32*package.MIB and self.persist(data) is True,'unavailable')
            self.doc=candidate
            return expected+1


class Decision:
    """One server-issued request, bound to the initial resource generation."""
    def __init__(self,request,owner,now,config):
        s.validate(s.ADMISSION,config)
        self.request=request
        self.owner=owner
        self.start=now
        self.deadline=now+5000
        self.limit=config.get('decisionSeconds',5)
        self.scorer=config.get('priorityResource')
        self.deferred=False
        self.done=False

    def cancel(self):
        self.done=True

    def apply(self,op,request,owner,now,*,message='',seconds=None,fraction=None,allow=None,priority=None):
        require(request==self.request,'invalid_arguments' if op=='Decide' else 'not_found')
        require(owner==self.owner,'permission_denied')
        if now>=self.deadline:
            self.cancel()
        require(not self.done,'not_found' if op=='SetProgress' else 'conflict')
        if op=='Decide':
            require(type(allow) is bool,'invalid_arguments')
            if priority is not None:
                require(self.scorer==owner[0],'permission_denied')
                require(allow and type(priority) is int and -100<=priority<=100,'invalid_arguments')
            self.done=True
            return allow,priority or 0
        require(type(message) is str and message.strip() and len(message.encode())<=200 and
                not re.search(r'[\x00-\x1f\x7f]',message),'invalid_arguments')
        if op=='Defer':
            require(not self.deferred,'conflict')
            seconds=5 if seconds is None else seconds
            require(type(seconds) is int and 5<=seconds<=self.limit,'invalid_arguments')
            self.deadline=self.start+seconds*1000
            self.deferred=True
        else:
            require(op=='SetProgress' and self.deferred,'not_found')
            require(type(fraction) in (int,float) and 0<=fraction<=1,'invalid_arguments')


class Seats:
    """One instance, serialized by authority. Never accept a client-provided ticket or score."""
    def __init__(self,doc):
        self.a=deepcopy(doc['admission'])
        self.capacity=doc['maxPlayers']
        self.live=set()
        self.entering=set()
        self.held={}
        self.queue={}

    def expire(self,now):
        self.held={p:end for p,end in self.held.items() if now<end}
        self.queue={p:t for p,t in self.queue.items() if now<t['last']+10000}

    def remove(self,p):
        self.queue.pop(p,None)
        self.held.pop(p,None)
        self.entering.discard(p)

    def disconnect(self,p,cause,now,verified):
        if cause in ('lost','timeout') and p in self.queue:
            self.expire(now)
            return
        was_live=p in self.live
        self.live.discard(p)
        self.remove(p)
        grace=self.a.get('graceSeconds',0)
        if was_live and grace and verified is True and cause in ('lost','timeout'):
            self.held[p]=now+1000*grace

    def free(self,p):
        used=self.live|self.entering|self.held.keys()
        outstanding=max(0,self.a['reserved']-len(used.intersection(self.a['priority'])))
        return len(used)+(0 if p in self.a['priority'] else outstanding)<self.capacity

    def ranked(self,now):
        self.expire(now)
        return sorted(self.queue,key=lambda p:(-self.queue[p]['score'],self.queue[p]['since'],self.queue[p]['ticket']))

    def revoke(self,owner):
        for t in self.queue.values():
            if t['owner']==owner:
                t['score']=0

    def request(self,p,ticket,now,*,verified,approved,score=0,owner=None):
        self.expire(now)
        require(type(approved) is bool and type(verified) is bool,'invalid_arguments')
        require(p not in self.live and p not in self.entering,'already_connected')
        if not approved or self.a['maintenance'] or self.a['mode']=='nobody' or (
                self.a['mode']=='whitelist' and p not in self.a['whitelist']):
            self.remove(p)
            raise SystemExit('not_admitted')
        if score:
            require(owner and owner[0]==self.a.get('priorityResource'),'permission_denied')
        require(type(score) is int and -100<=score<=100,'invalid_arguments')
        if p in self.held:
            require(verified is True,'identity_required')
        else:
            if p in self.queue:
                require(self.queue[p]['ticket']==ticket,'conflict')
                self.queue[p]['last']=now
            else:
                s.validate(s.TOKEN,ticket)
                require(all(r['ticket']!=ticket for r in self.queue.values()),'conflict')
                self.queue[p]=dict(ticket=ticket,since=now,last=now,score=score,owner=owner)
            first=next((k for k in self.ranked(now) if self.free(k)),None)
            if first!=p:
                if len(self.queue)>self.a['queue']:
                    self.remove(p)
                    raise SystemExit('server_full')
                return 'queued'
        self.remove(p)
        self.entering.add(p)
        return 'entering'


def check_reply(method,request,body,methods):
    if method=='admission.capabilities':
        require(set(body['methods'])==set(methods).intersection(s.ADMISSION_OPS),'invalid_request')
    elif method=='admission.status':
        require(body['connected']+body['held']+body['entering']+body['free']==body['capacity']
                and body['reserved']<=body['capacity'],'invalid_request')
        host,port=body['address'].split('#')[0].rsplit(':',1)
        if ':' in host:
            require(host.startswith('[') and host.endswith(']'),'invalid_request')
            try:
                ipaddress.IPv6Address(host[1:-1])
            except ValueError:
                raise SystemExit('invalid_request')
        else:
            require(len(host)<=253 and all(re.fullmatch(r'[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?',x)
                    for x in host.split('.')),'invalid_request')
        require(1<=int(port)<=65535 and (body['identity']=='verified' or
                not body['verificationAvailable'] and body['visibility']!='public'),'invalid_request')
    elif 'offset' in request:
        offset=request['offset']
        field=next(k for k in ('players','tickets','records') if k in body)
        rows=body[field]
        require(body['generation']==request['generation'] and
                len(rows)==min(32,body['total']-offset),'conflict')
        keys=[r['player'] if type(r) is dict else r for r in rows]
        require(len(keys)==len(set(keys)),'invalid_request')
        for k in ('connection','ticket','id'):
            if rows and type(rows[0]) is dict and k in rows[0]:
                require(len({r[k] for r in rows})==len(rows),'invalid_request')
        if field=='tickets':
            require(all(t['position']==offset+i+1 for i,t in enumerate(rows)),'invalid_request')
        if field=='players':
            require(keys==sorted(keys),'invalid_request')
        if field=='records':
            require([r['id'] for r in rows]==sorted(r['id'] for r in rows),'invalid_request')
            require(all(r['action']=='ban' and (not r['untilMs'] or r['untilMs']>r['atMs']) for r in rows),'invalid_request')
    else:
        require(body['generation']==request['generation']+int(body['changed']),'conflict')


class Administration:
    """One instance dispatcher under the native authority lock. Persist before visibility."""
    def __init__(self,seats,ledger,methods,audit):
        self.seats=seats
        self.ledger=ledger
        self.methods=set(methods)
        self.audit=audit
        self.lock=RLock()
        self.generation=0

    def enter(self,player,ticket,now,utc,*,verified,approved,score=0,owner=None):
        # Both clocks are native inputs. Never compare UTC moderation time to monotonic holds.
        with self.lock:
            if player in active(self.ledger.doc,self.ledger.profile,utc):
                self.seats.remove(player)
                raise SystemExit('banned')
            before=(set(self.seats.queue),set(self.seats.held),self.seats.entering.copy())
            try:
                return self.seats.request(player,ticket,now,verified=verified,approved=approved,
                                          score=score,owner=owner)
            finally:
                if before!=(set(self.seats.queue),set(self.seats.held),self.seats.entering):
                    self.generation+=1

    def mutate(self,method,body,actor,authorized,audit_id,now):
        with self.lock:
            require(method in self.methods and method in s.ADMISSION_OPS,'unsupported')
            require(method in authorized,'unauthorized')
            shape,result=s.ADMISSION_OPS[method]
            require(result is s.ACK,'invalid_request')
            s.validate(shape,body)
            s.validate(s.TOKEN,audit_id)
            s.validate(s.RECORD['properties']['by'],actor)
            require(body['generation']==self.generation and self.generation<9007199254740991,'conflict')
            require(body['reason'].strip(),'invalid_request')
            a=deepcopy(self.seats.a)
            p=body.get('player')
            group,action=method.split('.')
            if group=='bans':
                duration=body.get('durationSeconds',0)
                record=dict(id=audit_id,player=p,action='ban' if action=='add' else 'unban',
                            reason=body['reason'],by=actor,atMs=now,untilMs=now+duration*1000 if duration else 0)
                self.ledger.append(self.ledger.doc['generation'],record,now)
            else:
                if group in ('whitelist','priority'):
                    if group=='whitelist':
                        require(a['mode']=='whitelist','unsupported')
                    if action=='add':
                        require(p not in a[group],'conflict')
                        a[group].append(p)
                    else:
                        require(p in a[group],'not_found')
                        a[group].remove(p)
                    require(not a['reserved'] or a['priority'],'conflict')
                    require(a['mode']!='whitelist' or set(a['priority'])<=set(a['whitelist']),'conflict')
                elif action=='maintenance':
                    a['maintenance']=body['enabled']
                elif action=='reserved':
                    require(body['slots']<=self.seats.capacity and
                            (not body['slots'] or a['priority']),'invalid_request')
                    a['reserved']=body['slots']
                elif action=='remove':
                    require(p in self.seats.queue and self.seats.queue[p]['ticket']==body['ticket'],'not_found')
                else:
                    raise SystemExit('unsupported')
                s.validate(s.ADMISSION,a)
                require(self.audit(dict(id=audit_id,by=actor,atMs=now,method=method,body=deepcopy(body))) is True,'internal')
            changed=a!=self.seats.a or group=='bans' or method=='admission.remove'
            self.seats.a=a
            if method=='bans.add':
                self.seats.disconnect(p,'ban',now,False)
            elif method in ('whitelist.remove','admission.remove'):
                self.seats.remove(p)
            elif method=='admission.maintenance' and a['maintenance']:
                self.seats.queue.clear()
                self.seats.entering.clear()
                self.seats.held.clear()
            self.generation+=int(changed)
            return dict(generation=self.generation,changed=changed,auditId=audit_id)


class Transfer:
    """Contract boundary only. No directory, endpoint, token generation or networking."""
    def __init__(self,source,destination,marker,registry,authorized):
        require(registry is not None,'unavailable')
        require(source!=destination and destination in registry and marker in registry[destination],
                'invalid_arguments')
        require(authorized is True,'permission_denied')
        self.source=self.writer=source
        self.destination=destination
        self.marker=marker
        self.state='pending'

    def cancel(self):
        require(self.state!='committed','already_committed')
        require(self.state=='pending','unavailable')
        self.state='cancelled'

    def finish(self,*,admitted,receipt,expired=False):
        require(self.state=='pending','conflict')
        if receipt=='unknown':
            self.writer=None
            self.state='recovering'
        elif admitted is True and not expired and receipt=='committed':
            self.writer=self.destination
            self.state='committed'
        else:
            require(receipt=='aborted','conflict')
            self.state='cancelled'

    def recover(self,receipt):
        require(self.state=='recovering' and receipt in ('committed','aborted'),'unavailable')
        self.writer=self.destination if receipt=='committed' else self.source
        self.state='committed' if receipt=='committed' else 'cancelled'

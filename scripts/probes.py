"""Materialize SDK observations. Instructions are test inputs, never runtime messages."""
from functools import lru_cache
from contract import require, read, distinct
from framework import BASE, ROOT
import runtime_contract as runtime
import property_values
import creator
import feedback

GATES=read(ROOT/'integration/gates.json')
POLICIES=read(ROOT/'integration/policies.json')
ROLES=('standalone','client','server')
PHASES=['stop','error','travel','reload','revocation']
TARGETS={
    'events':dict(deliveries=1,filterMiss=0,afterUnsubscribe=0,forgedPublish=0,extraFieldsAccepted=0),
    'hooks':dict(order=['before','commit','after'],invalidPatch='callback_error',
                 unauthorizedReplacement=0,observerRollbacks=0),
    'components':dict(wrongParentAccepted=0,wrongKindAccepted=0,removedWhileReferenced=0,staleWrites=0),
    'slots':dict(duplicateAccepted=0,providerOrder=['default','selected','replacement','default'],
                 activeAfterFailure='default',activeAfterRestart='selected')
}


@lru_cache(None)
def sources():
    api=read(BASE/'generated/api.json')
    bindings=read(BASE/'generated/bindings.json')['bindings']
    props={p['id']:p for p in read(BASE/'generated/properties.json')['properties']}
    cases={c['id']:c for c in read(BASE/'conformance/cases.json')}
    registry={v['id']:v for group in api['registry'].values() for v in group.values()}
    scenarios={s['id']:s for s in read(BASE/'generated/role-scenarios.json')}
    values=read(BASE/'conformance/property-values.json')
    owners={k:w['id'] for w in read(BASE/'handoffs/backlog.json')['workPackages'] for k in w['apis']}
    return api,bindings,props,cases,registry,scenarios,values,owners


@lru_cache(None)
def wp_deps():
    return {w['id']:tuple(w['dependencies']) for w in read(BASE/'handoffs/backlog.json')['workPackages']}


def probe_dependencies(row):
    """Return direct and transitive work-package dependencies required to execute a probe."""
    _,_,_,_,registry,_,_,owners=sources()
    deps=wp_deps()
    direct=set()
    if row['owner'] in deps:
        direct.add(row['owner'])
    setup=row.get('setup')
    if isinstance(setup,dict) and setup.get('selector') in registry:
        gate_api=registry[setup['selector']]['gate']
        if gate_api in owners:
            direct.add(owners[gate_api])
    stimulus=row.get('stimulus')
    if isinstance(stimulus,dict) and stimulus.get('transition') in owners:
        direct.add(owners[stimulus['transition']])
    closure=set()
    stack=list(direct)
    while stack:
        wp=stack.pop()
        if wp in closure:
            continue
        closure.add(wp)
        stack.extend(deps.get(wp,()))
    return sorted(closure)


def validate_gates(rows,gates=None,policies=None):
    """Enforce monotonic work-package, role, feature and diagnostics boundaries per gate."""
    gates=GATES if gates is None else gates
    policies=POLICIES if policies is None else policies
    known_wps=set(wp_deps())
    known_features=set(read(BASE/'compatibility/features.json'))
    require(gates and set(gates)==set(policies),'Gate and policy key mismatch')
    order=sorted(gates,key=lambda g:(require(g.isdigit(),'Numeric gate ID '+str(g)),int(g))[1])
    seen_wps=set()
    for gate in order:
        policy=policies[gate]
        suite=gates[gate]
        require(policy.get('scope') in ('milestone','pre-release') and policy.get('releaseAcceptance') is False,
                gate+' must not claim release acceptance')
        allowed_roles=set(policy.get('roles',[]))
        allowed_wps=set(policy.get('workPackages',[]))
        allowed_features=set(policy.get('features',[]))
        allowed_adapters=set(policy.get('adapters',[]))
        require(allowed_roles and allowed_roles<=set(ROLES),gate+' invalid roles')
        require(allowed_wps and allowed_wps<=known_wps,gate+' invalid work packages')
        require(seen_wps<=allowed_wps,gate+' non-monotonic work package sequence')
        require(allowed_features and allowed_features<=known_features,gate+' invalid features')
        require(type(policy.get('diagnostics')) is bool,gate+' missing diagnostics flag')
        seen_wps=allowed_wps
        require(suite and set(suite)<=allowed_adapters,gate+' disallowed adapter')
        for adapter,ids in suite.items():
            distinct(ids)
            for key in ids:
                require(key in rows,gate+' unknown probe '+key)
                row=rows[key]
                require(row['adapter']==('native' if adapter=='network' else adapter),gate+' adapter '+key)
                require(row['role'] in allowed_roles,gate+' role violation '+key)
                missing_wps=set(probe_dependencies(row))-allowed_wps
                require(not missing_wps,gate+' dependency violation '+key+': '+','.join(sorted(missing_wps)))
                if isinstance(row.get('setup'),dict):
                    missing_features=set(row['setup'].get('features',[]))-allowed_features
                    require(not missing_features,gate+' feature violation '+key+': '+','.join(sorted(missing_features)))
                if key=='shipping/diagnostics':
                    require(policy['diagnostics'],gate+' diagnostics not enabled')


@lru_cache(None)
def catalog():
    api,bindings,props,cases,registry,scenarios,values,owners=sources()
    rows={}
    def add(key,name,role,setup,stimulus,expected,cleanup,adapter='native'):
        require(key not in rows and setup and stimulus and expected and cleanup,key)
        rows[key]=dict(id=key,api=name,role=role,owner=owners.get(name,adapter),adapter=adapter,
                       setup=setup,stimulus=stimulus,expected=expected,cleanup=cleanup)
    for key,code in runtime.matrix(bindings,api['registry'],cases.values(),props.values()):
        kind,ref,*parts=key.split('/')
        name,role=(parts[:2] if kind=='target' else
                   (props[ref]['api'] if kind=='property' else cases[ref]['api'] if kind=='case' else ref,parts[0]))
        b=bindings[name]
        seed=cases['accept-'+name]
        setup=dict(owner='demo.test',instance='fresh',seed=seed['setup'],role=role,
                   features=b['requiredFeatures'].get(role,[]),grants=b['requiredGrants'])
        action=dict(input=seed['input'],probe=parts[1:])
        expected=dict(code=code,orphans=0)
        cleanup=b['cleanup']
        if kind=='case':
            c=cases[ref]
            setup.update(precondition=c['setup'],grants=c['capabilities'],selector=c.get('registry'))
            action=dict(input=c['input'],case=ref,property=c.get('property'))
            expected['effects']=c['expected']
            if ref=='core-01':
                expected.update(order=['A','B'],scoreSeenByB=1)
            if c.get('raises'):
                expected.update(stackDelta=0)
            cleanup=c['cleanup']
        elif kind=='property':
            p=props[ref]
            mode=parts[1]
            fixture=values['fixtures'][ref]
            setup.update(state=values['state'],property=ref,grants=p['permissions'])
            action.update(value=fixture[mode],path=p.get('path'),selector=p.get('selector'),
                          case=p['positiveTest' if mode=='accept' else 'negativeTest'])
            expected.update(siblingsChanged=0)
            if mode=='accept':
                expected['readback']=fixture[mode]
            else:
                expected['writes']=0
        elif kind=='scenario':
            s=scenarios[key.rsplit('/',1)[0]]
            setup.update(features=s['features'],grants=s['capabilities'],selector=s['registry'])
            action.update(input=s['input'],fixture=s['fixture'])
            if code=='ok':
                expected.update(effects=s['expected'],arity=b['returnArity'])
            if parts[1]=='reload':
                expected.update(staleDeliveries=0,newGenerationCalls=1)
        elif kind=='target':
            entry=registry[ref]
            rules=entry['operations'][name]
            setup.update(selector=ref,grants=rules['grants'],features=rules['features'].get(role,[]))
            action=dict(operation=name,target=ref,probe=parts[2:])
            if code=='ok':
                group=ref.split('.')[1]
                action.update(transition=entry['gate'],checks=list(TARGETS[group]))
                expected.update(TARGETS[group],afterRevoke=0,invalidRegistrations=0)
                if group=='hooks':
                    expected.update(vetoCommits=0 if entry['cancellable'] else 1,
                                    immutableChanges=0,patchApplied=bool(entry['mutable']))
                if group=='events':
                    expected['payloadType']=entry['payload']
        elif kind=='binding':
            probe=parts[1]
            if probe=='signature':
                expected.update(arity=b['returnArity'],parameters=b['parameters'],returns=b['returns'])
            if probe=='generation':
                expected.update(staleDeliveries=0,newGenerationCalls=1)
            if probe in ('completion','cancel'):
                expected.update(completions=1,afterStop=0)
        if 'deny' in parts:
            setup['grants']=[x for x in setup['grants'] if x!=parts[-1]]
        if 'without' in parts:
            setup['features']=[x for x in setup['features'] if x!=parts[-1]]
        if code in ('permission_denied','unsupported_environment') or 'deny' in parts or 'without' in parts:
            expected['writes']=0
        add(key,name,role,setup,action,expected,cleanup)
    require(len(rows)==18266,'01 native matrix drift')
    for s in read(BASE/'conformance/scenarios.json'):
        add(s['id'],s['api'],s['role'],{k:v for k,v in s.items() if k not in ('operations','expect')},
            s['operations'],s['expect'],'stop both states')
    for c in read(ROOT/'fixtures/consent.json'):
        add('shipping/'+c['id'],None,'standalone','authorized external launcher, fresh test project',
            [m['method'] for m in c['messages']],dict(state=c['result'],processExited=False),
            'disconnect, verify continued play, close via host','shipping')
    add('shipping/diagnostics',None,'standalone','mutually negotiated '+feedback.PROFILE,
        [m['frame']['method'] for m in feedback.fixture()],dict(state='closed',processExited=False),
        'unsubscribe, disconnect and verify continued play','shipping')
    for op in GATES['06']['cli']:
        add(op,None,'standalone','isolated FORMA_DATA_DIR and first-project',op,
            dict(exitCode=0),'discard temporary data','cli')
    validate_gates(rows)
    return rows


def selected(adapter,gate):
    if gate!='all':
        return list(GATES[gate].get(adapter,[]))
    return [k for k,v in catalog().items() if
            (v['adapter']==adapter or adapter=='network' and v['adapter']=='native' and
             v['role'] in ('client','server') and
             'network' in v['setup'].get('features',[]))]


def event_value(kind,value):
    api=sources()[0]
    if kind.endswith('[]'):
        return type(value)==list and all(event_value(kind[:-2],v) for v in value)
    if kind in api['types']:
        return event_payload(api['types'][kind],value)
    if kind=='boolean':
        return type(value)==bool
    if kind=='integer':
        return type(value)==int and -(2**63)<=value<2**63
    return runtime.field_value(kind,value,api)


def event_payload(fields,payload):
    allowed={k.rstrip('?'):v for k,v in fields.items()}
    return (type(payload)==dict and payload.keys()<=allowed.keys() and
            all(k.endswith('?') or k in payload for k in fields) and
            all(event_value(allowed[k],v) for k,v in payload.items()))


def sample(kind):
    api=sources()[0]
    if kind.endswith('[]'):
        return [sample(kind[:-2])]
    if kind in api['enums']:
        return api['enums'][kind][0]
    if kind in api['types']:
        return {k.rstrip('?'):sample(v) for k,v in api['types'][kind].items()}
    return {'integer':1,'number':1.25,'boolean':True}.get(kind,'demo.test')


def pure():
    """Run value, authorization and planner oracles without a native process."""
    api,bindings,props,cases,registry,scenarios,values,owners=sources()
    passed=[]
    for key,row in catalog().items():
        if key.startswith('property/'):
            ref=key.split('/')[1]
            ok=property_values.valid(props[ref],row['stimulus']['value'],api,values['state'])
            require(bool(ok)==key.endswith('/accept'),key)
        elif key.startswith('target/'):
            setup=row['setup']
            entry=registry[setup['selector']]
            code=runtime.guard(entry,row['api'],row['role'],setup['grants'],setup['features'],'1.0.0')
            require(code==row['expected']['code'],key)
        else:
            continue
        passed.append(key)
    creator.selection(read(BASE/'platform/selection.json'),api['registry'])
    for name,entry in api['registry']['events'].items():
        fields=entry['fields']
        data=sample(entry['payload'])
        require(event_payload(fields,data) and not event_payload(fields,dict(data,unknown=True)),name)
        key=entry['filter']
        if key:
            require(runtime.eligible(entry,{key:data[key]},data) and
                    not runtime.eligible(entry,{key:'demo.miss'},data),name)
        passed.append('payload/'+name)
    for name,entry in api['registry']['hooks'].items():
        require(runtime.plan(api,name,{},[{'action':'pass'}])==('ok',{}),name)
        try:
            runtime.plan(api,name,{},[{'action':'patch','patch':{'unknownField':1}}])
        except SystemExit as e:
            require(str(e)=='callback_error',name)
        else:
            require(False,name)
        passed.append('planner/'+name)
    for name in api['registry']['slots']:
        for provider in ['native','off',dict(provider='demo.first',version='1.0.0'),
                         dict(provider='demo.second',version='1.0.0')]:
            creator.selection(dict(slots={name:provider},replacements={}),api['registry'])
        passed.append('selection/'+name)
    return passed

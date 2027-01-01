"""Implementation gates shared by contract compilation and native report review."""
import argparse
import hashlib
import math
from pathlib import Path
import re

from contract import ROLES, distinct, dump, read, require, version

BASE = Path(__file__).resolve().parents[1] / 'contract/v1'
EXTRA = {'Damage.Resolve': ['health.control']}
OMISSION = {
    'Connections.Defer.seconds':'five seconds total from native dispatch',
    'Connections.Decide.priority':'neutral score zero, native FIFO',
    'Commands.Execute.arguments':'empty argument list',
    'Events.Subscribe.once':'false, remain until explicitly removed',
    'Config.Get.fallback':'missing_key when absent',
    'Permissions.Has.player':'current trusted actor, then standalone local player, otherwise false',
    'Streaming.List.cursor':'first page', 'Maps.List.cursor':'first page',
    'Appearance.ListBodies.cursor':'first page',
    'HTTP.Request.secret':'no credential, endpoint must permit anonymous access',
    'Vehicles.Repair.wheel':'repair body integrity only',
    'Previews.Create.appearance':'catalog default pose and materials',
    'Zones.Register.id':'private callback only, no named native events',
    'Physics.ApplyImpulse.point':'centre of mass',
    'HTTP.Send.secret':'no credential, endpoint must permit anonymous access',
    'HTTP.SendWebhook.secret':'no credential, endpoint must permit anonymous access',
    'Permissions.HasRole.player':'current trusted actor, then standalone local player, otherwise false'
}
# A hook is bound to a gameplay transition, including equivalent high-level paths.
CROSSINGS = {
    'Damage.Resolve':['damage.apply','health.change'],
    'Weapons.Fire':['weapon.fire','damage.apply'],
    'Health.Change':['health.change'], 'Health.Recover':['health.change'],
    'Interactions.Use':['interaction.begin'], 'Interactions.Synchronize':['interaction.complete'],
    'Entities.CreatePersistent':['entity.create'], 'Vehicles.Create':['entity.create'],
    'AI.Spawn':['entity.create'], 'AI.OrderGroup':['ai.order'],
    'Clothing.SetLayer':['clothing.equip'], 'Clothing.ApplyOutfit':['appearance.apply'],
    'Movement.ApplyProfile':['movement.change'],
    'VehicleHandling.SetProperty':['vehicle.handling'], 'VehicleHandling.Reset':['vehicle.handling']
}
RANGES = {
    'Vehicles.SelectGear.gear':[-1,10], 'Vehicles.SetWheelCondition.index':[0,63],
    'Time.SetScale.scale': [0,4], 'Hooks.Before.priority': [-100,100],
    'Hooks.After.priority': [-100,100], 'Movement.Modify.speedScale': [0.1,2],
    'Entities.RequestControl.durationMs': [1,10000], 'Math.Interpolate.alpha': [0,1],
    'Drawing.Submit.durationMs': [1,10000], 'Entities.Query.radius': [1,100],
    'Entities.Query.limit': [1,128], 'Audio.SetVolume.gain': [0,1],
    'Audio.SetGroup.gain': [0,1], 'Camera.Effect.weight': [0,1],
    'UI.Progress.fraction': [0,1], 'UI.Update.fraction': [0,1],
    'Vehicles.Repair.amount': [0,1], 'Health.Set.points': [0,100],
    'Timers.SetTimeout.delayMs': [1,86400000], 'Timers.SetInterval.intervalMs': [10,86400000],
    'Maps.List.limit': [1,64], 'Appearance.ListBodies.limit': [1,64], 'Streaming.List.limit': [1,64],
    'Notifications.Show.durationMs': [1,60000], 'Camera.Blend.durationMs': [0,60000],
    'Weather.Transition.blendMs': [0,60000]
}
LENGTHS = {
    'Textures.Compose.layers':[1,8], 'Storage.Transaction.writes':[1,64],
    'Storage.Migrate.writes':[1,64], 'Drawing.Submit.items':[1,128],
    'MapUI.Route.points':[2,128], 'UI.Patch.changes':[1,128],
    'Interactions.Synchronize.reservations':[1,8], 'Controls.Restrict.controls':[1,5],
    'UI.Select.choices':[1,32]
}
RECORD_LIMITS = {
    'FormaWheelCondition.wear':[0,1], 'FormaWheelCondition.damage':[0,1], 'FormaWheelCondition.brakeWear':[0,1],
    'FormaActionOptions.holdMs':[0,10000], 'FormaActionOptions.slots':[1,8],
    'FormaActionOptions.participants?':[1,8], 'FormaMotionOptions.rate':[0.25,2],
    'FormaMotionOptions.blendMs':[0,2000], 'FormaAudioOptions.pitch':[0.5,2],
    'FormaAudioOptions.fadeMs':[0,5000], 'FormaAudioPatch.fadeMs?':[0,5000],
    'FormaAudioPatch.gain?':[0,1], 'FormaAudioPatch.pitch?':[0.5,2],
    'FormaWeatherState.rain':[0,1], 'FormaWeatherState.snow':[0,1],
    'FormaWeatherState.fog':[0,1], 'FormaMotionProfile.airControl':[0,1],
    'FormaIKGoal.weight':[0,1], 'FormaPlaybackPatch.weight?':[0,1],
    'FormaPlaybackPatch.rate?':[0.25,2], 'FormaPrompt.progress':[0,1],
    'FormaFlightControls.flaps?':[0,1], 'FormaFlightControls.rotor?':[0,1],
    'FormaMarineControls.trim?':[-1,1], 'FormaDriveAssist.assist?':[0,1],
    'FormaSweep.limit':[1,64], 'FormaPageRequest.limit':[1,64],
    'FormaAssetQuery.limit':[1,64], 'FormaPlaylist.crossfadeMs':[0,5000],
    'FormaLobbyQuery.maxPingMs':[1,5000], 'FormaSquadOrder.spacing':[0.25,25],
}
RECORD_LENGTHS = {
    'FormaLayout.elements':[1,128], 'FormaPlaylist.clips':[1,32],
    'FormaDesign.layers':[0,8], 'FormaSweep.ignore':[0,64],
    'FormaSquadOrder.agents':[1,16], 'FormaBehaviourOrder.route?':[2,64],
    'FormaPathOptions.avoid':[0,16], 'FormaJointAction.participants':[1,8],
    'FormaJointAction.props':[0,16]
}


def validate_pairs(catalog, cases):
    index = {case['id']: case for case in cases}
    distinct([c["id"] for c in cases])
    for case in cases:
        if "property" in case:
            prefix = "reject" if "error" in case else "accept"
            require(case["id"]=="prop-"+prefix+"-"+case["property"].replace(".", "-")
                    and case["api"] in catalog and
                    (prefix=="accept" or case["error"] in catalog[case["api"]]["errors"])
                    and catalog[case["api"]]["capability"] in case["capabilities"], "Invalid property scenario")
    for key, f in catalog.items():
        yes, no = (index.get(prefix+key) for prefix in ('accept-','reject-'))
        require(yes and no and yes['api']==no['api']==key, 'Missing paired cases for '+key)
        require(not yes.get('error') and not yes.get('raises') and yes['input']!=no['input'], key)
        require((no.get('raises') is True and not f['errors'] and 'error' not in no) or
                (no.get('error') in f['errors'] and 'raises' not in no), key+' negative expectation')
        for case in (yes,no):
            require(set(EXTRA.get(key,[])) <= set(case['capabilities']), key+' additional grants')
    return index


def validate_bounds(api, catalog):
    for table, is_length in ((RANGES,False),(LENGTHS,True),(RECORD_LIMITS,False),(RECORD_LENGTHS,True)):
        for name, bounds in table.items():
            owner, arg = name.rsplit('.',1)
            if owner in api['types']:
                kind = api['types'][owner].get(arg)
            else:
                kind = next((p['type'] for p in catalog.get(owner,{}).get('parameters',[]) if p['name']==arg),None)
            require(kind and bounds[0]<=bounds[1] and (kind.endswith('[]') if is_length
                    else kind in ('integer','number')), 'Constraint drift '+name)


def guard(entry, operation, role, grants, modules, runtime):
    rule = entry['operations'].get(operation)
    if not rule:
        return 'invalid_definition'
    if role not in rule['floors']:
        return 'unsupported_environment'
    if not version(rule['floors'][role])<=version(runtime)<(2,0,0) or not set(rule['features'][role])<=set(modules):
        return 'unavailable'
    if not set(rule['grants'])<=set(grants):
        return 'permission_denied'
    return 'ok'


def eligible(entry, selectors, payload):
    key = entry['filter']
    require(type(selectors) is dict and (not selectors or (key and set(selectors)=={key})), 'invalid_definition')
    require(selectors or entry['frequency']=='edge','invalid_definition')
    if not selectors:
        return True
    require(isinstance(selectors[key],str) and selectors[key], 'invalid_definition')
    return payload.get(key)==selectors[key]


def field_value(kind, value, api):
    if kind in ('integer','number'):
        return type(value) in ((int,) if kind=='integer' else (int,float)) and math.isfinite(value)
    if kind in api['enums']:
        return value in api['enums'][kind]
    if kind in api['types']:
        fields = api['types'][kind]
        return (type(value) is dict and value.keys()==fields.keys() and
                all(field_value(t,value[k],api) for k,t in fields.items()))
    if kind in api['aliases']:
        return field_value(api['aliases'][kind],value,api)
    return kind=='string' and type(value) is str and bool(value) and '\0' not in value


def plan(api, target, initial, decisions):
    """Pure contract oracle for ordered planner outputs. World checks stay native."""
    entry=api['registry']['hooks'][target]
    current=dict(initial)
    for decision in decisions:
        require(type(decision) is dict, 'callback_error')
        action=decision.get('action')
        if action in ('pass','cancel'):
            require(len(decision)==1,'callback_error')
            if action=='cancel':
                require(entry['cancellable'],'callback_error')
                return 'blocked',initial
            continue
        require(action=='patch' and set(decision)=={'action','patch'},'callback_error')
        change=decision['patch']
        require(type(change) is dict and change and set(change)<=set(entry['mutable']),'callback_error')
        for name, value in change.items():
            require(field_value(entry['fields'][name],value,api),'callback_error')
        current.update(change)
    return 'ok',current


def bundle(api, catalog, cases, bindings):
    index=validate_pairs(catalog,cases)
    validate_bounds(api,catalog)
    registry=api['registry']
    require({k+'.'+p['name'] for k,d in bindings.items() for p in d['parameters']
             if p['optional']}==OMISSION.keys(), 'Missing omission policy')
    require(CROSSINGS.keys()<=bindings.keys(),'Missing hooked operation')
    selectors={}
    for group,entries in registry.items():
        for value in entries.values():
            for operation,rule in value['operations'].items():
                selectors.setdefault(operation,[]).append(value['id'])
    for key,d in bindings.items():
        f=catalog[key]
        d['requiredGrants']=sorted({f['capability'],*EXTRA.get(key,[])})
        d['selectors']=selectors.get(key,[])
        d['onOmission']={p['name']:OMISSION[key+'.'+p['name']] for p in d['parameters'] if p['optional']}
        d['hookPoints']=CROSSINGS.get(key,[k for k,v in registry['hooks'].items()
                                          if v['gate']==key and k!='interaction.begin'])
        require(set(d['hookPoints'])<=registry['hooks'].keys(), key+' hook points')
        if d['hookPoints']:
            d['errors']=sorted(set(d['errors']) | {'blocked','recursion_limit','callback_error'})
            f['errors']=d['errors']
            require({'blocked','recursion_limit','callback_error'} <= set(d['errors']),key+' hook failures')
        d['deadline']='none'
        if 'completion' in d:
            d['deadline']='30000 ms'
            if key in ('Network.Request','WebUI.Request','Exports.Request'):
                d['deadline']='5000 ms'
            elif key=='HTTP.Request':
                d['deadline']='10000 ms'
            elif key in ('UI.Confirm','UI.Select','Session.Join','Session.Leave'):
                d['deadline']='120000 ms'
            elif key in ('Animation.Play','Animation.PlayOn','Animation.PlayMontage','Media.Play','Cinematics.Play'):
                d['deadline']='end of playback or cancellation'
        d['lifetime']='resource generation'
        if key.startswith(('Storage.','Files.','Settings.','Character.Save','Clothing.SaveOutfit')):
            d['lifetime']='generation-scoped task, durable commits survive'
        if key.startswith(('Camera.','Interactions.','Entities.','Components.','Attachments.','Physics.','Zones.')):
            d['lifetime']='owner generation and world epoch'
        d['behaviour']=f['behaviour']
        d['constraints']={label:{k.split('.')[-1]:v for k,v in table.items() if k.startswith(key+'.')}
                          for label,table in [('inclusive',RANGES),('counts',LENGTHS)]}
        d['acceptance']=index['accept-'+key]['expected']
        d['example']=f['example']
        d['rejection']=index['reject-'+key]['input']
    return dict(schema=1,version=api['version'],status='public',recordRanges=RECORD_LIMITS,
                recordCounts=RECORD_LENGTHS,roles=ROLES,registry='registry.json',
                bindings='bindings.json',cases='../conformance/cases.json',
                instructions='../handoffs/claude-code.md')


def role_scenarios(bindings, registry, cases):
    """Bind positive seeds and fault injections to the actual role, including selector floors."""
    index = {c["id"]:c for c in cases}
    targets = {v["id"]:v for group in registry.values() for v in group.values()}
    for name, binding in bindings.items():
        seed = index["accept-"+name]
        for role in binding["environments"]:
            grants = set(binding["requiredGrants"])
            features = set(binding["requiredFeatures"][role])
            floor = binding["minimumRuntime"][role]
            selector = seed.get("registry")
            action, expected = seed["input"], seed["expected"]
            if selector:
                def eligible_target(key):
                    return role in targets[key]["operations"][name]["floors"]
                if not eligible_target(selector):
                    selector = next(k for k in binding["selectors"] if eligible_target(k))
                    action = "Invoke "+name+" for "+selector+" using its exact registry shape"
                    expected = "Resolve only "+selector+" under "+role+" authority and enforce its lifecycle"
                rule = targets[selector]["operations"][name]
                grants.update(rule["grants"])
                features.update(rule["features"][role])
                floor = max(floor, rule["floors"][role], key=version)
            errors = binding["errors"]
            checks = {"accept":"ok", "reload":"ok",
                      "malformed":"invalid_arguments" if "invalid_arguments" in errors else "lua_error"}
            for code in ("invalid_handle", "not_owned", "not_owner", "streamed_out"):
                if code in errors:
                    checks[code] = code
            yield dict(id="scenario/"+name+"/"+role, api=name, environment=role,
                       minimumRuntime=floor, features=sorted(features), capabilities=sorted(grants),
                       registry=selector, fixture=seed["id"], input=action, expected=expected,
                       cleanup=binding["cleanup"], checks=checks)


def matrix(bindings, registry, cases, properties=None):
    """Yield mandatory Win64 profile rows. The native runner supplies the observations."""
    for case in cases:
        yield 'case/'+case['id']+'/'+case['environment'], case.get('error','lua_error' if case.get('raises') else 'ok')
    for key,d in bindings.items():
        for role in ROLES['local']:
            stem='binding/'+key+'/'+role+'/'
            if role not in d['environments']:
                yield stem+'role','unsupported_environment'
                continue
            for probe in d['probes']:
                if probe in ('role','grant','missingModule'):
                    continue
                yield stem+probe, 'cancelled' if probe=='cancel' else 'ok'
            for cap in d['requiredGrants']:
                yield stem+'deny/'+cap,'lua_error' if d['failureMode']=='legacy_direct' else 'permission_denied'
            for feature in d['requiredFeatures'][role]:
                if feature!='core':
                    yield stem+'without/'+feature,'unavailable'
    for group in registry.values():
        for entry in group.values():
            for op, rules in entry['operations'].items():
                for role in ROLES['local']:
                    stem='target/'+entry['id']+'/'+op+'/'+role
                    if role not in rules['floors']:
                        yield stem,'unsupported_environment'
                        continue
                    yield stem,'ok'
                    for cap in rules['grants']:
                        yield stem+'/deny/'+cap,'permission_denied'
    for scenario in role_scenarios(bindings, registry, cases):
        for check, code in scenario["checks"].items():
            yield scenario["id"]+"/"+check, code
    if properties:
        case_index = {c['id']: c for c in cases}
        for prop in properties:
            for role in prop['roles']:
                yield 'property/'+prop['id']+'/'+role+'/accept', 'ok'
                neg = case_index[prop['negativeTest']]
                yield 'property/'+prop['id']+'/'+role+'/reject', neg.get('error', 'lua_error')


def row_role(key):
    parts=key.split('/')
    return parts[3] if parts[0]=='target' else parts[2]


def filter_role(rows,role='all'):
    if role=='all':
        return list(rows)
    require(role in ROLES['local'],'Unknown role '+str(role))
    return [(k,v) for k,v in rows if row_role(k)==role]


def digest(base):
    from framework import fingerprint, public
    return fingerprint(public(base))


def verify(report, expected, fingerprint, platform='Win64', role='all'):
    require(report.get('contract')==fingerprint and platform in ('Win64','Mac') and report.get('platform')==platform,'Wrong contract or platform')
    require(re.fullmatch('[0-9a-f]{40}',report.get('revision','')), 'Missing engine revision')
    if role!='all':
        require(role in ROLES['local'] and report.get('role')==role,'Wrong or missing role scope')
    else:
        require(report.get('role','all')=='all','Partial role report cannot satisfy full verification')
    rows=report['observations']
    distinct([row['id'] for row in rows])
    require(set(expected)=={row['id'] for row in rows},'Missing or unexpected native observation')
    for row in rows:
        require(row.get('code')==expected[row['id']] and row.get('passed') is True and
                type(row.get('orphans')) is int and row['orphans']==0 and
                all(isinstance(row.get(k),str) and row[k].strip() for k in ('test','evidence')),row['id'])


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--verify',type=Path)
    parser.add_argument('--plan',action='store_true')
    parser.add_argument('--platform',choices=['Win64','Mac'],default='Win64')
    parser.add_argument('--role',choices=['all',*ROLES['local']],default='all')
    args=parser.parse_args()
    bindings=read(BASE/'generated/bindings.json')['bindings']
    props_path=BASE/'generated/properties.json'
    props=read(props_path)['properties'] if props_path.exists() else None
    all_rows=list(matrix(bindings,read(BASE/'generated/registry.json'),read(BASE/'conformance/cases.json'),props))
    distinct([name for name,_ in all_rows])
    rows=filter_role(all_rows,args.role)
    fingerprint=digest(BASE)
    blocked=[r for r in ROLES['local'] if args.role!='all' and r!=args.role]
    if args.verify:
        verify(read(args.verify),dict(rows),fingerprint,args.platform,args.role)
        if args.role=='all':
            print('Native report structure and expectations match. Review evidence separately.')
        else:
            print(f'Role {args.role} verified ({len(rows)} observations). Blocked roles: {blocked}. releaseEligible=false.')
    elif args.plan:
        plan=dict(contract=fingerprint,platform=args.platform,expected=dict(rows))
        if args.role!='all':
            plan.update(role=args.role,blockedRoles=blocked,releaseEligible=False)
        print(dump(plan),end='')
    else:
        print(len(rows),'required observations, contract',fingerprint)

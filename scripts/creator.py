"""Compile public discriminated contracts. No engine discovery or registration."""
import re
from contract import ROLES, distinct, read, require, dump
from development import PKG, validate


def selection(config, registry, locked=None):
    require(config.keys() == {'slots', 'replacements'}, 'Provider selection')
    for group, table in [('slots', 'slots'), ('replacements', 'hooks')]:
        require(type(config[group]) is dict, group)
        for name, choice in config[group].items():
            entry = registry[table].get(name)
            require(entry and entry.get('replaceable', True), name)
            if group == 'slots' and choice in ('off', 'native'):
                continue
            require(type(choice) is dict and choice.keys() == {'provider', 'version'} and
                    isinstance(choice['provider'], str) and isinstance(choice['version'], str), name)
            expected = locked.get(choice['provider']) if locked is not None else entry.get('version', '1.0.0')
            require(choice['version'] == expected, 'Unapproved provider or version: ' + name)
            validate(PKG, choice['provider'])


# Independent review boundary for protected operations. Never accept an arbitrary binding as a hook.
HOOK_GATES = {
    'character.spawn':'Character.Select', 'character.respawn':'Character.Respawn',
    'damage.apply':'Damage.Apply', 'health.change':'Health.Set', 'vehicle.enter':'Vehicles.Enter',
    'vehicle.exit':'Vehicles.Exit', 'interaction.begin':'Interactions.Register',
    'interaction.complete':'Interactions.Complete', 'entity.create':'Entities.Create',
    'entity.destroy':'Entities.Destroy', 'weapon.equip':'Weapons.Equip',
    'movement.change':'Movement.SetMode', 'camera.change':'Camera.Blend',
    'player.possess':'Player.Possess',
    'player.teleport':'Player.RequestTeleport',
    'clothing.equip':'Clothing.Equip',
    'appearance.apply':'Appearance.Apply',
    'attribute.set':'Attributes.Set',
    'vehicle.engine':'Vehicles.SetEngine',
    'weapon.fire':'Weapons.Fire',
    'weapon.reload':'Weapons.Reload',
    'movement.traverse':'Movement.Traverse',
    'entity.transform':'Entities.SetTransform',
    'world.transition':'World.Transition',
    'ai.order':'AI.Order',
    'connection.decide':'Connections.Decide',
    'server.kick':'Server.Kick',
    'server.announce':'Server.Announce',
    'health.incapacitate':'Health.Incapacitate',
    'status.apply':'StatusEffects.Apply',
    'vehicle.handling':'VehicleHandling.Apply',
    'vehicle.repair':'Vehicles.Repair',
    'weapon.projectile':'Weapons.SpawnProjectile',
    'weather.change':'Weather.Transition',
    'environment.calendar':'Environment.SetCalendar',
    'instance.move':'Instances.Move',
    'travel.request':'Travel.Transfer',
    'entity.ownership':'Entities.TransferOwnership',
    'physics.constraint':'Physics.CreateConstraint',
    'resource.reload':'Resources.Reload',
}


def compile_registry(base, api, catalog):
    reg = read(base / 'platform/registry.json')

    types, callbacks = api['types'], api['callbacks']
    inputs, patches, payloads = [], [], []
    enums = dict(events='NativeName', hooks='HookTarget', components='ComponentKind', slots='FeatureSlot')
    require(reg.keys() == enums.keys(), 'Registry sections')
    require(reg['hooks'].keys()==HOOK_GATES.keys(), 'Hook allowlist')
    require(reg['slots'].keys()==set('hud interaction respawn camera selection movement map input controller combat damage weather minimap voice'.split()),
            'Feature allowlist')
    selection(read(base / 'platform/selection.json'), reg)
    for group, entries in reg.items():
        api['enums']['Forma'+enums[group]] = list(entries)
        keys = dict(events='gate authority source filter fields frequency', hooks='gate fields mutable cancellable replaceable',
                    slots='gate default version profileRequired', components='gate config parent')
        for name, e in entries.items():
            require(re.fullmatch(r'[a-z][a-z0-9]*\.[a-z][a-z0-9]*' if group in ('hooks','events')
                                 else r'[a-z][a-zA-Z]*', name), name)
            require(e.keys() == set(keys[group].split()) and e['gate'] in catalog, name)
            gate = catalog[e['gate']]
            stem = 'Forma' + ''.join(part[0].upper()+part[1:] for part in name.split('.'))
            if group == 'events':
                require(isinstance(e['fields'],dict) and e['fields'], name)
                require(e['authority'] in ROLES and set(ROLES[e['authority']]) <= set(gate['environments']), name)
                require(re.fullmatch('[A-Z][A-Za-z]+', e['source']) and e['frequency'] in ('edge','sample'), name)
                require(e['filter'] in (None, 'entity','player','resource','zone','action','key','instance','channel','effect') and
                        (e['filter'] or e['frequency']=='edge'), name)
                if e['filter']:
                    k = e['filter']
                    require(e['fields'].get(k) == types['FormaEventFilter'][k+'?'], name)
                payload = stem+'Event'
                require(payload not in types and payload+'Callback' not in callbacks, name)
                types[payload] = e['fields']
                payloads.append(payload)
                callbacks[payload+'Callback'] = f'fun(event: {payload})'
                e.update(payload=payload, callback=payload+'Callback')
            elif group == 'hooks':
                require(e['gate']==HOOK_GATES[name], name)
                require(gate['authority'] in ('presentation', 'authority', 'server') and
                        (gate['authority'] == 'presentation') == (name == 'camera.change'), name)
                require(type(e['mutable']) is list and type(e['cancellable']) is bool and
                        e['replaceable'] is bool(e['mutable']), name)
                distinct(e['mutable'])
                editable = {'profile','spawn','amount','value','seat','transform','asset','mode','durationMs','reason','message','instance'}
                require(set(e['mutable']) <= editable & e['fields'].keys(), name)
                ctx = stem+'Input'
                require(ctx not in types, name)
                types[ctx] = e['fields']
                inputs.append(ctx)
                decision = stem+'Decision'
                types[decision] = {'action':'FormaHookAction'}
                e.update(input=ctx, immutable=sorted(e['fields'].keys()-set(e['mutable'])),
                         observer=stem+'Observer', callback=stem+'Planner', decision=decision)
                if e['mutable']:
                    e['patch'] = stem+'Patch'
                    types[e['patch']] = {k+'?':e['fields'][k] for k in e['mutable']}
                    types[decision]['patch?'] = e['patch']
                    patches.append(e['patch'])
                callbacks[e['callback']] = f'fun(ctx: {ctx}): {decision}'
                callbacks[e['observer']] = f'fun(ctx: {ctx})'
            elif group == 'components':
                require(e['config'] in types and e['parent'] in ('prop','rig','scene','socket','body','pawn','agent','vehicle','character','entity'), name)
                e['change'] = stem+'ComponentChange'
                require(e['change'] not in types, name)
                types[e['change']] = dict(types['FormaComponentChange'], **{'config?':e['config']})
            else:
                require(e['version']=='1.0.0' and type(e['profileRequired']) is bool and
                        re.fullmatch('[a-z][A-Za-z]*', e['default']), name)
            e.setdefault('authority', 'authority' if group=='components' else gate['authority'])
            e.update(id='forma.'+group+'.'+name, environments=ROLES[e['authority']],
                     capability=gate['capability'], feature=gate['feature'], status='public')
    api['aliases']['FormaComponentConfig'] = '|'.join(e['config'] for e in reg['components'].values())
    api['enums']['FormaHookAction'] = ['pass','cancel','patch']
    types['FormaHookDecision'] = {'action':'FormaHookAction','patch?':'|'.join(patches)}
    callbacks['FormaNativeCallback'] = 'fun(event: '+'|'.join(payloads)+')'
    callbacks['FormaHookObserver'] = 'fun(ctx: '+'|'.join(inputs)+')'
    callbacks['FormaHookDecisionCallback'] = callbacks['FormaHookObserver']+': FormaHookDecision'
    return reg


def specialize(reg, catalog):
    from contract import version
    from runtime_contract import EXTRA
    operations = dict(events=['NativeEvents.Subscribe'], hooks=['Hooks.Before','Hooks.After','Hooks.Replace'],
                      components=['Components.Add','Components.Update'], slots=['Features.Get','Features.Register'])
    for group, entries in reg.items():
        for name, e in entries.items():
            gate = catalog[e['gate']]
            e['operations'] = {}
            for key in operations[group]:
                if key == 'Hooks.Replace' and not e['replaceable']:
                    continue
                f = catalog[key]
                grants = {f['capability']} if key=='Features.Get' else {f['capability'], e['capability']}
                grants.update(EXTRA.get(key,[]))
                e['operations'][key] = dict(grants=sorted(grants),
                    floors={role:max(f['minimumRuntime'][role],gate['milestone'],key=version)
                            for role in e['environments']},
                    features={r:sorted(set(f['requiredFeatures'][r]) |
                        set(gate['requiredFeatures'].get(r,[gate['feature']]))) for r in e['environments']})
                if group == 'slots':
                    continue
                arg = 'config' if group == 'components' else 'callback'
                narrow = e['config'] if group == 'components' else e['observer' if key=='Hooks.After' else 'callback']
                if key=='Components.Update':
                    arg, narrow = 'change', e['change']
                params = []
                for p in f['parameters']:
                    t = p['type']
                    if p['name']==arg:
                        t = narrow
                    elif p['name'] in ('target','kind','event'):
                        t = '"'+name+'"'
                    params.append(p['name']+': '+t)
                f.setdefault('variants',[]).append('fun('+', '.join(params)+'): '+f['returns'])
            if group=='events':
                e.update(delivery='best effort, at most once', order='commit sequence then subscription order',
                         lifetime='resource generation', cleanup='unsubscribe, stop or revoke, drop queued records',
                         owner='subscriber', maxHz=10 if e['frequency']=='sample' else None)
            elif group=='hooks':
                e.update(priority=[-100,100],order='descending priority, resource ID bytes, registration ordinal',
                         reentry='deny', instructions=10000, microseconds=250, owner='registrant generation',
                         cleanup='remove, stop or revoke', failure='abort planning, isolate observer failures')
            elif group=='components':
                e.update(owner='creator generation', cleanup='remove, parent loss, stop or revoke')
            else:
                e.update(fallback='native', owner='selected generation', cleanup='deactivate before replacement')


# Logical adapter groups, independent of Unreal module layout.
ADAPTERS = {
    'Runtime':'Log Commands Resources Events Exports Timers Config Permissions Runtime Tasks Localization Debug Game Experience Time Features NativeEvents Hooks Subscriptions',
    'Scene':'Assets Entities Attachments Components Tags World Maps Spawns Environment Weather Lighting Streaming Interiors Physics Math Navigation Zones Interactions',
    'Actors':'Player Players Character Appearance Clothing Attributes Health Damage StatusEffects Movement Animation IK Ragdoll Controls Vehicles VehicleHandling AI Weapons',
    'Presentation':'UI WebUI HUD Cursor Screen Drawing MapUI Notifications Previews Prompts Camera Cinematics Audio Voice Media Input Effects Materials Textures Markers',
    'Online':'Network Server Session Connections Identity Replication State Instances Travel',
    'Persistence':'Storage Database Files HTTP JSON Secrets Settings'
}
SNAPSHOTS = set(('Players.List Players.Find Vehicles.Telemetry AI.Perception Physics.Raycast Physics.Overlap '
                 'Physics.Sweep Navigation.Project Entities.Find Entities.Query Entities.ResolvePersistent '
                 'Maps.Find Maps.Check Tags.Get Spawns.Find Character.List Voice.Activity Storage.Read').split())


def outputs(api, catalog, cases, docs, inventory):
    reg = api['registry']
    adapters = {ns:module for module,names in ADAPTERS.items() for ns in names.split()}
    require(adapters.keys()==api['namespaces'].keys(),'Unclassified native namespace')
    bindings = {}
    pages = docs['pages']
    lines = ['# Creator registries', '', 'See [dispatch rules](../platform/interception.md) and [binding handoff](../handoffs/framework.md). The grant below is additional to the registration grant. Exact floors and role dependencies are in [registry.json](registry.json).','']
    for group, entries in reg.items():
        lines += ['## '+group.title(), '']
        for name,e in entries.items():
            pages[group+'/'+name] = dict(kind=group,title=name,keywords=name.split('.'),contract=e,
                functions=['function/Forma.'+k for k in [e['gate'],*e['operations']]])
            lines += ['### '+name, '', f"`{e['id']}` · {e['authority']} · {e['capability']} · {e['feature']} · {e['gate']}", '']
            if 'fields' in e:
                lines.append('Fields '+', '.join(f"`{k}: {v}`" for k,v in e['fields'].items())+'.')
            if group=='events':
                lines.append(f"{e['source']} → `{e['callback']}` · {e['frequency']} · filter {e['filter'] or 'none'}")
            elif group=='hooks':
                lines.append(f"Return `{e['decision']}` · editable {', '.join(e['mutable']) or 'none'} · cancel {e['cancellable']} · replace {e['replaceable']}")
            elif group=='components':
                lines.append(f"Parent {e['parent']} · config `{e['config']}`")
            else:
                lines.append(f"Native {e['default']} · interface {e['version']} · profile required {e['profileRequired']}")
            lines.append('')
    lines += ['## Feature matrix','','Feature | Version | Direct surface','---|---|---']
    for name, v in api['features'].items():
        keys = sorted(k for k,f in catalog.items() if f['feature']==name)
        pages['feature/'+name] = dict(kind='feature', title=name, keywords=[name],version=v,
                                      functions=['function/Forma.'+k for k in keys])
        lines.append(' | '.join([name,v,', '.join(keys)]))
    lines += ['', '## Example requirements', '', 'File | Role | Floor | Grants | Modules','---|---|---|---|---']
    for path,info in inventory.items():
        pages['example/'+path] = dict(kind='example',title=path,keywords=info['calls'],contract=info,
                                       functions=['function/Forma.'+k for k in info['calls']])
        lines.append(f"[{path}](../examples/{path}) | {info['role']} | {info['minimumRuntime']} | "+', '.join(info['capabilities'])+' | '+', '.join(info['features']))
    for key,f in catalog.items():
        ns = f['namespace']
        mode = f['authority']
        read_only = key in SNAPSHOTS or f['name'].startswith(('Get','Has','Is','List','Exists','Identify')) or ns=='Math'
        replication = {'authority':'validated instance commit','server':'server private',
                       'presentation':'local presentation','client':'authenticated request','local':'state local'}[mode]
        if read_only:
            replication = 'visible snapshot only'
        elif ns in ('Storage','Database','HTTP','Files','Secrets','Travel','Identity','Connections'):
            replication = 'private service, no implicit broadcast'
        elif ns in ('State','Replication','Network'):
            replication = 'declared audience and direction'
        elif ns in ('Hooks','NativeEvents','Features'):
            replication = 'local registration, target policy at dispatch'
        task = 'completion' in f
        heavy = key in ('Entities.Create','Entities.CreateLocal','Entities.CreatePersistent','Components.Add',
                        'Vehicles.Create','AI.Spawn','Physics.Sweep','Entities.Query','Drawing.Submit','WebUI.Create')
        cost = 'scheduled' if task else 'bounded batch' if heavy else 'snapshot' if read_only else 'inline'
        tests = [c['id'] for c in cases if c['api']==key]
        fields = ('namespace','name','parameters','returns','returnArity','errors','authority','environments',
                  'capability','feature','requiredFeatures','minimumRuntime','ownership','cleanup','milestone',
                  'nativeStatus','additionalReturns','overloads','completion','variants','failureMode')
        d = {k:f[k] for k in fields if k in f}
        d.update(id='forma.lua.'+key, module=adapters[ns], thread='owner game thread', cost=cost,
                 execution='async' if task else 'sync', replication=replication,
                 security='private' if ns in ('Identity','Secrets','Voice','Storage','Database','Files','HTTP','Settings')
                          else 'privileged' if mode in ('authority','server') or ns in ('Hooks','Features','NativeEvents') else 'sandbox',
                 callbacks={p['name']:api['callbacks'][p['type']] for p in f['parameters'] if p['type'] in api['callbacks']},
                 limits=dict(ownerInstructionsPerTick=500000, simultaneousTasks=32 if task else 0,
                             perSecond={'Log':20,'Network':20,'HTTP':4}.get(ns),
                             profile='strict', policy='../handoffs/framework.md'),
                 tests=tests, evidence=f.get('evidence', []), probes=['signature','grant','generation']+
                     (['role'] if len(f['environments'])<3 else [])+(['completion','cancel'] if task else [])+
                     (['missingModule'] if f['feature']!='core' else []))
        bindings[key]=d
    import runtime_contract
    runtime = runtime_contract.bundle(api, catalog, cases, bindings)
    data = dict(schema=1,target=api['version'],status='public',types='api.json',registry='registry.json',
                errors=api['errors'],features=api['features'],bindings=bindings)
    scenarios = list(runtime_contract.role_scenarios(bindings, api['registry'], cases))
    return {'role-scenarios.json':dump(scenarios), 'runtime.json':dump(runtime),'bindings.json':dump(data),'registry.json':dump(reg),'registries.md':'\n'.join(lines)+'\n'}


def check_examples(reg, inventory, files, directory):
    """Resolve extra target guards for literal registrations in the shipped fixtures."""
    from contract import version
    from runtime_contract import EXTRA
    for path in files:
        entry = inventory[path.relative_to(directory).as_posix()]
        role = entry['role']
        entry['capabilities'] = sorted(set(entry['capabilities']).union(
            *(EXTRA.get(key,[]) for key in entry['calls'])))
        source = path.read_text(encoding='utf8')
        for group, entries in reg.items():
            operations = {op for e in entries.values() for op in e['operations']}
            for op in sorted(operations.intersection(entry['calls'])):
                index = 1 if group=='components' else 0
                prefix = r'Forma\.'+re.escape(op)+r'\s*\(\s*'+(r'[^,]+,\s*' if index else '')
                matches = re.findall(prefix+r'["\']([A-Za-z0-9.]+)["\']',source)
                require(matches and len(matches)==len(re.findall(prefix,source)), path)
                for name in matches:
                    require(name in entries and op in entries[name]['operations'], name)
                    guard = entries[name]['operations'][op]
                    require(role in guard['floors'], name)
                    entry['minimumRuntime']=max(entry['minimumRuntime'],guard['floors'][role],key=version)
                    entry['capabilities']=sorted(set(entry['capabilities']+guard['grants']))
                    entry['features']=sorted(set(entry['features']+guard['features'][role]))

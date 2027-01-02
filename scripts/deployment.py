"""09D offline checks. Untrusted inputs never initiate I/O or confer authority."""
from server import CAPS, FP, order, package, policy, require, schema as s
from server_delivery import signed


def digest(value):
    return package.digest(package.encode(value))


def settings(doc, layers=(), *, secrets=(), complete=True):
    """Lower approved dotted keys to existing operator rules and nested layers."""
    s.validate(s.SETTINGS,doc)
    fields={f['key']:f for f in doc['fields']}
    require(len(fields)==len(doc['fields']),'duplicate_field')
    rules={}
    values={}
    private=set()
    for key,f in fields.items():
        require(f['group'] in doc['groups'] and not any(k.startswith(key+'.') for k in fields),'invalid_group')
        kind=f['kind']
        if kind=='secret':
            require(f['visibility']=='server' and f['apply']=='restart' and
                    not {'default','visibleIf','enum','items','min','max','minLength','maxLength'} & f.keys(),
                    'invalid_secret')
            private.add(key)
            continue
        require(('items' in f)==(kind=='array') and
                ('enum' not in f or kind=='string') and
                (not {'min','max'} & f.keys() or kind in ('number','integer')) and
                (not {'minLength','maxLength'} & f.keys() or kind in ('string','array')) and
                f.get('minLength',0)<=f.get('maxLength',1024) and
                (kind!='array' or f.get('minLength',0)<=128),'invalid_constraints')
        if 'visibleIf' in f:
            test=f['visibleIf']
            ref=test['key']
            require(ref in rules and rules[ref]['visibility']=='public' and rules[ref]['kind']!='array',
                    'invalid_visibility')
            policy.check_value(rules[ref],test['equals'])
        rules[key]={k:f[k] for k in ('kind','visibility','required','items','enum','min','max') if k in f}
    require(set(secrets)<=private,'unknown_secret')
    def apply(key,v):
        require(key in rules,'invalid_configuration')
        f=fields[key]
        s.validate(s.VALUE,v)
        policy.check_value(rules[key],v)
        if type(v) in (str,list):
            require(f.get('minLength',0)<=len(v)<=f.get('maxLength',1024),'invalid_length')
        values[key]=v
    for key,f in fields.items():
        if 'default' in f:
            apply(key,f['default'])
    for layer in layers:
        for key,v in layer.items():
            apply(key,v)
    schema=dict(version=doc['version'],rules=rules)
    result={}
    for key,v in sorted(values.items()):
        name='server' if rules[key]['visibility']=='server' else 'defaults'
        node=result.setdefault(name,dict(version=doc['version'],values={}))['values']
        *parts,last=key.split('.')
        for part in parts:
            node=node.setdefault(part,{})
        node[last]=v
    # Validate even a partial setup, omitting only presence checks.
    if not complete:
        policy.snapshot(dict(version=doc['version'],rules={k:dict(v,required=False) for k,v in rules.items()}),result,'server')
    if complete:
        require(all(not fields[k]['required'] or k in secrets for k in private),'missing_secret')
        for role in ('server','client','standalone'):
            policy.snapshot(schema,result,role)
    return schema,result


def approve(raw,proof,key,owners,origins,*,fixture=False):
    doc=signed(raw,proof,key,'recipe',fixture=fixture)
    expected=(doc['source'],doc['publisher'],package.key_id(key))
    require(doc['source'] in ('community','official') and owners.get(doc['id'])==expected
            and doc.get('origin') in origins,'untrusted_recipe')
    return doc


def resolve(doc,selected=(),definitions=None):
    """Exact candidates only. CLI still verifies source bytes and manifest ranges."""
    s.validate(s.RECIPE,doc)
    require(doc['fingerprint']==FP,'incompatible')
    remote=doc['source'] in ('community','official')
    if remote:
        import re
        require(all(re.fullmatch('[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?',label)
                    for label in doc.get('origin','')[8:].split('.')),'invalid_origin')
    require(remote==('origin' in doc) and ('importSha256' in doc)==(doc['source']=='import'),'invalid_source')
    pins={p['id']:p for p in doc['packages']}
    roots=set(doc['required'])
    options=set(doc['optional'])
    require(len(pins)==len(doc['packages']) and not roots & options and
            len(set(selected))==len(selected) and set(selected)<=options,'conflict')
    graph={k:p['dependencies'] for k,p in pins.items()}
    require(set(order(graph,roots|options))==pins.keys(),'unreachable_package')
    require(not options.intersection(order(graph,roots)),'required_optional')
    require(doc['defaults'].keys()<=pins.keys(),'unknown_configuration')
    caps=set()
    for k,p in pins.items():
        for dep,version in graph[k].items():
            require(version==pins[dep]['version'],'conflict')
        caps.update(p['capabilities'])
        require('settingsSha256' in p or k not in doc['defaults'],'missing_settings')
        if 'settingsSha256' in p and definitions is not None:
            require(k in definitions and definitions[k].get('id')==k and
                    digest(definitions[k])==p['settingsSha256'],'settings_integrity')
            settings(definitions[k],[doc['defaults'].get(k,{})],complete=False)
    require(caps==set(doc['requirements']['capabilities']) and caps<=CAPS,'invalid_capabilities')
    roots.update(selected)
    sequence=order(graph,roots)
    return dict(schema=1,roots={k:'='+pins[k]['version'] for k in sorted(roots)},
                package=[dict(id=k,kind=pins[k]['kind'],version=pins[k]['version'],
                              checksum=pins[k]['checksum'],source='path',origin='packages/'+k,
                              dependencies=sorted(graph[k])) for k in sorted(sequence)])


def components(rows):
    require(len({r['kind'] for r in rows})==len(rows),'duplicate_component')
    require(all(r['fingerprint']==FP for r in rows) and
            len({(r['channel'],r['platform'],r['architecture']) for r in rows})<=1,'incompatible')


def plan(doc,inventory,recipe,definitions,lock,approved,available,*,profile_digest,import_digest=None):
    s.validate(s.INVENTORY,inventory)
    s.validate(s.PLAN,doc)
    components(inventory['components'])
    components(doc['components'])
    require({r['kind'] for r in doc['components']}=={'cli','server','manager'}
            and all(r in approved for r in doc['components']),'unapproved_component')
    s.validate(s.RECIPE,recipe)
    require(doc['profileSha256']==profile_digest and recipe.get('importSha256')==import_digest,'profile_integrity')
    require(doc['inventorySha256']==digest(inventory) and doc['recipeSha256']==digest(recipe)
            and doc['lockSha256']==package.digest(lock),'integrity')
    require(locked_bytes(recipe,doc['selected'],definitions)==lock,'lock_mismatch')
    prior=inventory['profiles'].get(doc['profile'])
    require((doc['action']=='update')==(prior is not None) and
            (doc['action']=='import')==(recipe['source']=='import') and
            ('upgrade' in recipe)==(prior is not None) and
            (prior is None or recipe['upgrade']['previousSha256']==prior),'conflict')
    require(recipe['requirements']['freeBytes']<=doc['freeBytes']<=available,'storage')
    merged={row['kind']:row for row in inventory['components']+doc['components']}
    components(list(merged.values()))
    result=dict(schema=1,generation=inventory['generation']+1,components=[merged[k] for k in sorted(merged)],
                profiles={**inventory['profiles'],doc['profile']:doc['profileSha256']})
    s.validate(s.INVENTORY,result)
    return result


def outcome(doc,before,after,events,result):
    s.validate(s.RESULT,result)
    for i,event in enumerate(events,1):
        s.validate(s.PROGRESS,event)
        require(event['transaction']==doc['transaction'] and event['sequence']==i,'invalid_sequence')
    phases=tuple(e['phase'] for e in events)
    require(phases and phases==s.PHASES[:len(events)] and result['transaction']==doc['transaction'],'invalid_progress')
    ok=result['status']=='installed'
    rollback=result['rollback']
    require(ok==(result['code']=='ok') and (not ok or phases==s.PHASES),'invalid_result')
    require((rollback=='unneeded')==(ok or 'activate' not in phases),'invalid_rollback')
    require(result['recoverable']==(rollback!='failed' and result['code'] in ('storage','interrupted','unhealthy')),
            'invalid_recovery')
    require(result['inventorySha256']==digest(after if ok else before),'wrong_inventory')


def local(doc,sdk,lock,projects,build):
    s.validate(s.LOCAL,doc)
    require(doc['fingerprint']==FP and doc['sdkSha256']==sdk and doc['lockSha256']==lock
            and projects==[doc['project']] and doc['buildId']==build,'incompatible')
    require(all(doc[k] for k in ('developerSupported','developerMode','trustedInstall','authorizedLocalLaunch'))
            and not doc['remoteSession'],'denied')
    return max(doc['versions'])


def discover(start,installations,expected_sdk):
    """Resolve a user-selected project and externally authenticated local inventory."""
    from server import directory, file
    directory(start)
    names=[n for n in ('forma.toml','experience.toml') if (start/n).exists() or (start/n).is_symlink()]
    require(len(names)==1,'ambiguous_project')
    file(start,names[0])
    lock=package.digest(file(start,'forma.lock'))
    s.validate(s.INVENTORY,installations)
    components(installations['components'])
    current={r['kind']:r for r in installations['components']}
    require('client' in current,'missing_client')
    require('sdk' in current and current['sdk']['sha256']==expected_sdk,'provision_sdk')
    return names,current['client']['buildId'],lock


def locked_bytes(recipe,selected,definitions):
    """Canonical schema 1 TOML for the exact local materialization of a recipe."""
    import json
    locked=resolve(recipe,selected,definitions)
    if not locked['package']:
        return b''  # server.toml experience and lockSha256 both use none
    lines=['schema = 1','','[roots]']
    lines.extend('"'+name+'" = "'+value+'"' for name,value in locked['roots'].items())
    for pin in locked['package']:
        lines.extend(['','[[package]]'])
        for key in ('id','version','source','origin','checksum','dependencies','kind'):
            lines.append(key+' = '+json.dumps(pin[key]))
    return ('\n'.join(lines)+'\n').encode()


def profile_digest(root):
    from server import file, profile, toml
    profile(root)
    raw=file(root,'server.toml')
    pins={'server.toml':package.digest(raw)}
    if toml(raw)['experience']=='experience':
        for name in ('experience.toml','forma.lock'):
            path='experience/'+name
            pins[path]=package.digest(file(root,path))
    return digest(pins)


def main():
    import argparse
    from pathlib import Path
    import sys
    parser=argparse.ArgumentParser(description='Compute a proposed lock only. No trust or installation.')
    parser.add_argument('recipe',type=Path)
    parser.add_argument('--select',action='append',default=[])
    parser.add_argument('--settings',type=Path,action='append',default=[])
    args=parser.parse_args()
    def load(path):
        return package.parse(package.bounded(path,4*package.MIB))
    definitions={}
    for path in args.settings:
        doc=load(path)
        settings(doc,complete=False)
        require(doc['id'] not in definitions,'duplicate_settings')
        definitions[doc['id']]=doc
    sys.stdout.buffer.write(locked_bytes(load(args.recipe),args.select,definitions))


if __name__=='__main__':
    try:
        main()
    except (OSError,ValueError,KeyError,TypeError,AttributeError,RecursionError,SystemExit) as error:
        if isinstance(error,SystemExit) and error.code==0:
            raise
        raise SystemExit('Invalid deployment input')

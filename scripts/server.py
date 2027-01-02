"""Offline server profile and wire checks. No process launch, downloads or installs."""
import argparse
import ipaddress
import json
from pathlib import Path
import sys

from contract import require, distinct, read
from framework import ROOT, BASE
import package
import policy
import server_schema as schema

RULES=read(BASE/'server/rules.json')
FP=(ROOT/'compatibility/fingerprint.sha256').read_text().strip()
CAPS=set(read(BASE/'compatibility/capabilities.json'))
EXAMPLES=ROOT/'fixtures/server'


def toml(data):
    try:
        import tomllib
    except ImportError:
        try:
            import tomli as tomllib
        except ImportError:
            raise SystemExit('TOML validation needs Python 3.11+ or tomli')
    return tomllib.loads(data.decode('utf8'))


def order(graph,roots):
    """Stable dependency waves. Missing and cyclic packages abort before startup."""
    require(set(roots)<=graph.keys(),'dependency_failed')
    todo=set(roots)
    remaining=set()
    while todo:
        key=todo.pop()
        if key in remaining:
            continue
        require(key in graph,'dependency_failed')
        remaining.add(key)
        todo.update(graph[key])
    result=[]
    while remaining:
        ready=sorted(k for k in remaining if set(graph[k])<=set(result))
        require(ready,'dependency_failed')
        result.extend(ready)
        remaining.difference_update(ready)
    return result


def safe(path):
    schema.validate(schema.FILE,path)
    parts=path.lower().split('/')
    require(all(not n.endswith('.') and n.split('.')[0] not in
                {'con','nul','prn','aux',*('com'+str(i) for i in range(1,10)),
                 *('lpt'+str(i) for i in range(1,10))} for n in parts),'Unsafe path')
    return parts


def check_config(doc):
    schema.validate(schema.SERVER,doc)
    safe(doc['profile'])
    try:
        ipaddress.ip_address(doc['bind'])
    except ValueError:
        raise SystemExit('Invalid bind address')
    require(doc['name'].strip(),'Blank server name')
    a=doc['admission']
    require(a['reserved']<=doc['maxPlayers'] and (not a['reserved'] or a['priority']),'Invalid reserves')
    require(bool(a['whitelist'])==(a['mode']=='whitelist'),'Whitelist mode requires an explicit list')
    require(not a['whitelist'] or set(a['priority'])<=set(a['whitelist']),'Invalid priority')
    if doc.get('identity',{}).get('mode')=='development':
        from admission import identity
        identity(doc,dict(schema=1,providers={}))
    if 'priorityResource' in a:
        require(a['queue'] and doc['experience']=='experience','Priority requires a queue and a resource')
    empty=doc['experience']=='none'
    require(empty==(not doc['resources']['start'])==(doc['resources']['lockSha256']=='none'),'Lock/profile mismatch')


def admission(doc,player,active,queued,approved=False,reserved_active=0):
    a=doc['admission']
    if a['maintenance']:
        return 'maintenance'
    if a['mode']=='nobody':
        return 'closed'
    if a['mode']=='whitelist' and player not in a['whitelist']:
        return 'not_whitelisted'
    if a['mode']=='script' and not approved:
        return 'not_admitted'
    reserved=max(0,a['reserved']-reserved_active) if player not in a['priority'] else 0
    if active>=doc['maxPlayers']-reserved:
        return 'queued' if queued<a['queue'] else 'server_full'
    return 'admitted'


def route_table(raw,owners):
    require(len(raw)<=RULES['network']['limits']['routeBytes'],'Route size')
    table=package.parse(raw)
    schema.validate(schema.NETWORK,table)
    require(table['routes'].keys()<=set(owners),'Unknown route owner')
    return table


def file(root,relative):
    path=root/relative
    require(path.resolve()==path.absolute() and path.is_file() and path.stat().st_nlink==1
            and not getattr(path.lstat(),'st_file_attributes',0)&1024,'Unsafe or missing '+relative)
    return package.bounded(path,2**20)


def check_local_source(root,pin,installed=False):
    # A portable path fixture has an explicit script/asset selection. Use CLI frozen
    # validation for arbitrary globs and registry pins, never approximate a checksum.
    require(pin['source']=='path','Use CLI frozen verification for non-path packages')
    origin=pin['origin']
    schema.validate(schema.FILE,origin)
    safe(origin)
    require(origin.startswith('packages/'),'Expected a profile-local package')
    folder=root/'experience'/('resources/'+pin['id'] if installed else origin)
    directory(folder)
    data=file(folder,'package.toml')
    manifest=toml(data)
    header=manifest['package']
    require(type(manifest['schema']) is int and manifest['schema']==1 and 'artifact_role' not in manifest and
            (header['id'],header['version'],header['type'])==(pin['id'],pin['version'],pin['kind']) and
            set(header.get('capabilities',[]))<=CAPS and
            sorted(manifest.get('dependencies',{}))==sorted(pin['dependencies']),'Package pin mismatch')
    require(not set(manifest).union(header).intersection({'operator','authorization','selection','permissions'}),'Package authorization')
    require('files' not in manifest,'Use CLI frozen verification for manifest file globs')
    entries={'package.toml':data}
    for key in ('scripts','distribution'):
        for role,paths in manifest.get(key,{}).items():
            require(role in ('server','client','shared'),'Unknown role')
            for name in paths:
                safe(name)
                require(name not in entries,'Duplicate source')
                entries[name]=file(folder,name)
    if installed:
        exact_tree(folder,entries)
    require(package.digest(package.archive(entries,resource=True))==pin['checksum'],'Source integrity')
    return header


def directory(path):
    require(path.is_dir() and path.resolve()==path.absolute() and
            not getattr(path.lstat(),'st_file_attributes',0)&1024,'Unsafe directory '+str(path))


def exact_tree(root,expected):
    """Enumerate only declared directories, never recurse into an untrusted link."""
    def walk(folder,names):
        directory(folder)
        parts={}
        for name in names:
            first,_,rest=name.partition('/')
            parts.setdefault(first,[]).append(rest)
        require({p.name for p in folder.iterdir()}==parts.keys(),'Unexpected or missing file in '+str(folder))
        for first,tails in parts.items():
            if tails!=['']:
                require('' not in tails,'Path conflict')
                walk(folder/first,tails)
    walk(root,expected)


def operator_files(root,pins,resources,providers):
    import creator
    optional=pins.get('files',{})
    base=root/'operator'
    expected={name+'.json':sha for name,sha in pins.items() if name!='files' and sha!=package.digest(b'')}
    expected.update(optional)
    if expected or base.exists() or base.is_symlink():
        exact_tree(base,expected)
    docs={}
    total=0
    for path,digest in sorted(expected.items()):
        raw=file(base,path)
        if path=='network.json':
            require(len(raw)<=RULES['network']['limits']['routeBytes'],'Route size')
        if path=='selection.json' or '/locales/' in path:
            require(len(raw)<=65536,'Selection or locale size')
        total+=len(raw)
        require(total<=RULES['operatorPins']['maxTotalBytes'] and package.digest(raw)==digest,path+' integrity')
        docs[path]=package.parse(raw)
        require(type(docs[path]) is dict,path+' object')
    configs={}
    for path in sorted(optional):
        value=docs[path]
        if path=='selection.json':
            registry=read(BASE/'generated/registry.json')
            creator.selection(value,registry,{k:h['version'] for k,h in providers.items()})
            for group,table,op in [('slots','slots','Features.Register'),('replacements','hooks','Hooks.Replace')]:
                for name,choice in value[group].items():
                    if isinstance(choice,str):
                        continue
                    owner=choice['provider']
                    entry=registry[table][name]
                    required=set(entry['operations'][op]['grants'])
                    roles=set(entry['environments']) & {'server','client'}
                    require(roles and 'security.json' in docs,'Missing provider authority')
                    for role in roles:
                        allowed=policy.effective(docs['security.json'],owner,role,
                                                 providers[owner].get('capabilities',[]),CAPS,CAPS)
                        require(required<=allowed,'Missing provider grant')
            continue
        _,owner,name=path.split('/',2)
        require(owner in resources,'Inactive configuration owner')
        if name.startswith('locales/'):
            import re
            require(all(re.fullmatch(policy.KEY,k) and
                    type(v) is str and len(v.encode())<=4096 for k,v in value.items()),'Invalid locale')
        else:
            configs.setdefault(owner,{})[name[:-5]]=value
    for layers in configs.values():
        require('rules' in layers,'Missing configuration rules')
        policy.snapshot(layers.pop('rules'),layers,'server')
    return docs


def profile(root):
    root=root.absolute()
    directory(root)
    require(not any((p/n).exists() for p in root.parents for n in
                ('server.toml','package.toml','experience.toml','forma.toml')),'Nested profile')
    doc=toml(file(root,'server.toml'))
    check_config(doc)
    require(not any((root/n).exists() for n in ('package.toml','experience.toml','forma.toml')),'Embedded profile')
    for name in ('operator','runtime','staged','experience','data','logs','cache','backups'):
        if (root/name).is_symlink() or (root/name).exists():
            directory(root/name)
    require(root.name==doc['profile'],'Wrong profile directory')
    require(not any((root/n).exists() or (root/n).is_symlink() for n in ('server.json','selection.json','permissions.json','config','access.json','network.json','security.json')),'Conflicting operator configuration')
    installed=root/'experience/resources'
    source=root/'experience/packages'
    live=installed.exists() or installed.is_symlink()
    if live:
        directory(installed)
    if doc['experience']=='none':
        if (root/'experience').exists() or (root/'experience').is_symlink():
            exact_tree(root/'experience',[])
    graph={}
    headers={}
    if doc['experience']!='none':
        raw=file(root,'experience/forma.lock')
        require(package.digest(raw)==doc['resources']['lockSha256'],'Lock integrity')
        lock=toml(raw)
        project=toml(file(root,'experience/experience.toml'))
        require(type(lock['schema']) is type(project['schema']) is int and lock['schema']==project['schema']==1 and lock['roots']==project['dependencies'],'Wrong roots')
        for pin in lock['package']:
            name=pin['id']
            schema.validate(schema.ID,name)
            schema.validate(schema.SHA,pin['checksum'])
            schema.validate(schema.VERSION,pin['version'])
            require(name not in graph and pin['kind'] in ('resource','bundle'),'Duplicate or invalid package')
            distinct(pin['dependencies'])
            require(project['sources'][name]==pin['origin'],'Source mismatch')
            headers[name]=check_local_source(root,pin,live)
            if live and (source.exists() or source.is_symlink()):
                directory(source)
                check_local_source(root,pin)
            graph[name]=pin['dependencies']
        require(set(project['sources'])==graph.keys(),'Unexpected source')
        if live:
            require({p.name for p in installed.iterdir()}==graph.keys(),'Installed graph mismatch')
        require(set(order(graph,lock['roots']))==graph.keys(),'Unreachable package')
        require(set(doc['resources']['start'])<=lock['roots'].keys(),'Unknown root')
    sequence=order(graph,doc['resources']['start'])
    resources={k for k in sequence if headers[k]['type']=='resource'}
    roots=doc['resources']['start']
    eligible=set(roots).union(*(graph[k] for k in roots))
    docs=operator_files(root,doc['operator'],resources,{k:headers[k] for k in resources & eligible})
    for name in ('network','security','access'):
        value=docs.get(name+'.json')
        if value is None:
            continue
        if name=='network':
            routes=value
            schema.validate(schema.NETWORK,routes)
            require(routes['routes'].keys()<=resources,'Unknown route owner')
            for owner,ways in routes['routes'].items():
                for direction in ways:
                    require(set(RULES['network'][direction])<=set(headers[owner]['capabilities']),'Route grant missing')
        elif name=='security':
            policy.validate(value)
        else:
            schema.validate(schema.ACCESS,value)
    scorer=doc['admission'].get('priorityResource')
    if scorer:
        require(scorer in resources and 'security.json' in docs and 'connections.admit' in
                policy.effective(docs['security.json'],scorer,'server',headers[scorer].get('capabilities',[]),
                                 CAPS,CAPS),'Missing queue priority authorization')
    return sequence


def grants(role,resource,requested,available,ceiling,operator,local=None,approved=False):
    def evaluate(doc):
        return policy.effective(doc,resource,role,requested,available,ceiling)
    if role=='server':
        return evaluate(operator) if operator else set()
    if approved is not True or not local:
        return set()
    if role=='client':
        return evaluate(local)&evaluate(operator) if operator else set()
    require(role=='standalone','unsupported_environment')
    return evaluate(local)


def permitted(access,player,permission):
    if access is None:
        return False
    schema.validate(schema.ACCESS,access)
    schema.validate(schema.PLAYER,player)
    entries=[access['everyone'],access['players'].get(player,{'allow':[],'deny':[]})]
    return any(permission in e['allow'] for e in entries) and all(permission not in e['deny'] for e in entries)


def route(table,resource,direction,topic,kind,payload,send,receive,*,reply=False,queued=0,
          count=0,used=0,pending=0):
    config=RULES['network']
    limits=config['limits']
    entry=table['routes'].get(resource,{}).get(direction,{}).get(topic)
    require(entry and entry['kind']==kind and (not reply or kind=='request'),'permission_denied')
    require(config[direction][0] in send and config[direction][1] in receive,'permission_denied')
    fields=entry['reply' if reply else 'fields']
    require(type(payload)==dict and payload.keys()==fields.keys(),'invalid_payload')
    for k,t in fields.items():
        require(type(payload[k]) in {'integer':(int,), 'number':(int,float), 'string':(str,),
                                     'boolean':(bool,)}[t],'invalid_payload')
    policy.portable(payload)
    size=len(json.dumps(payload,ensure_ascii=False,separators=(',',':')).encode())
    require(size<=limits['payloadBytes'],'invalid_payload')
    require(queued<limits['queued'] and count<limits['messagesPerSecond'] and used+size<=limits['bytesPerSecond']
            and (reply or kind!='request' or pending<limits['pending']),'quota_exceeded')


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('kind',choices=['profile','fixtures','lock',*schema.SCHEMAS])
    parser.add_argument('path',type=Path)
    parser.add_argument('--providers',type=Path,help='Trusted build provider registry for profile checks')
    parser.add_argument('--required-provider',help='Provider pinned by the trusted host build')
    args=parser.parse_args()
    require(not (args.providers or args.required_provider) or
            (args.kind=='profile' and args.providers),'Provider registry requires profile validation')
    if args.kind=='profile':
        result=profile(args.path)
        if args.providers:
            from admission import identity
            mode=identity(toml(file(args.path,'server.toml')),package.parse(package.bounded(args.providers,1048576)),
                          args.required_provider)
            print('Configured identity',mode,'(offline validation only)')
        print('Startup order',result)
    elif args.kind in ('fixtures','lock'):
        import server_fixtures
        if args.kind=='fixtures':
            server_fixtures.verify(args.path)
        else:
            sys.stdout.buffer.write(package.encode(server_fixtures.lock(args.path)))
    else:
        raw=package.bounded(args.path,(32 if args.kind=='moderation' else 4)*package.MIB)
        if args.kind=='server':
            check_config(toml(raw))
        else:
            doc=package.parse(raw)
            schema.validate(schema.SCHEMAS[args.kind],doc)
            if args.kind in schema.DEPLOYMENT:
                import deployment
                if args.kind=='settings':
                    deployment.settings(doc,complete=False)
                elif args.kind=='recipe':
                    deployment.resolve(doc)
                elif args.kind in ('inventory','plan'):
                    deployment.components(doc['components'])
            if args.kind in ('artifact','content','discovery','localDevelopment'):
                require(doc['fingerprint']==FP,'Wrong SDK')
            if args.kind=='moderation':
                import admission as door
                door.active(doc,doc['profile'],9007199254740991)
            if args.kind=='publisher':
                require(doc['fingerprint']==FP,'Wrong SDK')
            if args.kind=='artifact':
                from server_delivery import provenance
                provenance(doc)
            if args.kind=='network':
                route_table(raw,doc['routes'])
        print('Shape valid. No signature or execution credit.')


if __name__=='__main__':
    try:
        main()
    except (ValueError,KeyError,TypeError,OSError,AttributeError,RecursionError) as e:
        sys.exit('Rejected: '+str(e))

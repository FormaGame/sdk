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


def check_config(doc):
    schema.validate(schema.SERVER,doc)
    try:
        ipaddress.ip_address(doc['bind'])
    except ValueError:
        raise SystemExit('Invalid bind address')
    require(doc['name'].strip(),'Blank server name')
    a=doc['admission']
    require(a['reserved']<=doc['maxPlayers'] and (not a['reserved'] or a['priority']),'Invalid reserves')
    require(bool(a['whitelist'])==(a['mode']=='whitelist'),'Whitelist mode requires an explicit list')
    require(not a['whitelist'] or set(a['priority'])<=set(a['whitelist']),'Invalid priority')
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
    require(path.resolve()==path.absolute() and path.is_file() and path.stat().st_nlink==1,'Unsafe or missing '+relative)
    return package.bounded(path,2**20)


def check_local_source(root,pin):
    # A portable path fixture has an explicit script/asset selection. Use CLI frozen
    # validation for arbitrary globs and registry pins, never approximate a checksum.
    require(pin['source']=='path','Use CLI frozen verification for non-path packages')
    origin=pin['origin']
    schema.validate(schema.FILE,origin)
    require(origin.startswith('packages/'),'Expected a profile-local package')
    folder=root/'experience'/origin
    data=file(folder,'package.toml')
    manifest=toml(data)
    header=manifest['package']
    require(manifest['schema']==1 and 'artifact_role' not in manifest and
            (header['id'],header['version'],header['type'])==(pin['id'],pin['version'],pin['kind']) and
            set(header.get('capabilities',[]))<=CAPS and
            sorted(manifest.get('dependencies',{}))==sorted(pin['dependencies']),'Package pin mismatch')
    require('files' not in manifest,'Use CLI frozen verification for manifest file globs')
    entries={'package.toml':data}
    for key in ('scripts','distribution'):
        for role,paths in manifest.get(key,{}).items():
            require(role in ('server','client','shared'),'Unknown role')
            for name in paths:
                schema.validate(schema.FILE,name)
                require(name not in entries,'Duplicate source')
                entries[name]=file(folder,name)
    require(package.digest(package.archive(entries,resource=True))==pin['checksum'],'Source integrity')
    return header


def profile(root):
    root=root.absolute()
    doc=toml(file(root,'server.toml'))
    check_config(doc)
    graph={}
    headers={}
    if doc['experience']!='none':
        raw=file(root,'experience/forma.lock')
        require(package.digest(raw)==doc['resources']['lockSha256'],'Lock integrity')
        lock=toml(raw)
        project=toml(file(root,'experience/experience.toml'))
        require(lock['schema']==project['schema']==1 and lock['roots']==project['dependencies'],'Wrong roots')
        for pin in lock['package']:
            name=pin['id']
            schema.validate(schema.ID,name)
            schema.validate(schema.SHA,pin['checksum'])
            schema.validate(schema.VERSION,pin['version'])
            require(name not in graph and pin['kind'] in ('resource','bundle'),'Duplicate or invalid package')
            distinct(pin['dependencies'])
            require(project['sources'][name]==pin['origin'],'Source mismatch')
            headers[name]=check_local_source(root,pin)
            graph[name]=pin['dependencies']
        require(set(order(graph,lock['roots']))==graph.keys(),'Unreachable package')
        require(set(doc['resources']['start'])<=lock['roots'].keys(),'Unknown root')
    sequence=order(graph,doc['resources']['start'])
    for name,expected in doc['operator'].items():
        relative='operator/'+name+'.json'
        path=root/relative
        raw=file(root,relative) if path.exists() or path.is_symlink() else b''
        require(package.digest(raw)==expected,name+' integrity')
        if not raw:
            continue
        if name=='network':
            routes=route_table(raw,[k for k in sequence if headers[k]['type']=='resource'])
            for owner,ways in routes['routes'].items():
                for direction in ways:
                    require(set(RULES['network'][direction])<=set(headers[owner]['capabilities']),'Route grant missing')
        elif name=='security':
            policy.validate(package.parse(raw))
        else:
            schema.validate(schema.ACCESS,package.parse(raw))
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
    if not access:
        return False
    schema.validate(schema.ACCESS,access)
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
    args=parser.parse_args()
    if args.kind=='profile':
        print('Startup order',profile(args.path))
    elif args.kind in ('fixtures','lock'):
        import server_fixtures
        if args.kind=='fixtures':
            server_fixtures.verify(args.path)
        else:
            sys.stdout.buffer.write(package.encode(server_fixtures.lock(args.path)))
    else:
        raw=package.bounded(args.path,4*package.MIB)
        if args.kind=='server':
            check_config(toml(raw))
        else:
            doc=package.parse(raw)
            schema.validate(schema.SCHEMAS[args.kind],doc)
            if args.kind in ('artifact','content','discovery'):
                require(doc['fingerprint']==FP,'Wrong SDK')
            if args.kind=='network':
                route_table(raw,doc['routes'])
        print('Shape valid. No signature or execution credit.')


if __name__=='__main__':
    try:
        main()
    except (ValueError,KeyError,TypeError,OSError,AttributeError,RecursionError) as e:
        sys.exit('Rejected: '+str(e))

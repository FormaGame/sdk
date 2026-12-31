"""Single public ABI. Provenance, examples and execution results are not schema inputs."""
import hashlib
import json
from pathlib import Path
from server_schema import SCHEMAS
from contract import dump, read, require

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT/'contract/v1'
VERSION = '1.0.0'
PUBLIC = {
    'api':'schemas/api.json','bindings':'descriptors/bindings.json',
    'properties':'descriptors/properties.json','runtime':'descriptors/runtime.json',
    'registry':'descriptors/registry.json','packs':'descriptors/packs.json',
    'bridge':'webui/methods.json','security':'schemas/security.schema.json',
    'permissions':'schemas/permissions.schema.json','consent':'schemas/consent.schema.json',
    'development':'protocols/message.schema.json','diagnostics':'protocols/diagnostics.schema.json',
    'semantics':'descriptors/semantics.json','serverRules':'descriptors/server.json',
    **{'server.'+name:'schemas/server/'+name+'.schema.json' for name in SCHEMAS}
}


def reconcile(base, catalog):
    working = read(ROOT/'fixtures/working.json')
    require(len(working)==34, 'Foundation count')
    rows = []
    for key, prior in working.items():
        require(key in catalog, 'Missing foundation '+key)
        now = catalog[key]
        for field, value in prior.items():
            if field=='environments':
                require(value==['standalone'] and 'standalone' in now[field], key+' standalone role')
            elif key=='Tasks.Cancel' and field=='behaviour':
                require(value==now[field]+' Only the test adapter supplies pending tasks in this candidate.', key+' cancellation')
            else:
                require(now.get(field)==value, key+' foundation drift '+field)
        rows.append(dict(api=key, priorRoles=prior['environments'], roles=now['environments'],
                         preserved=sorted(set(prior)-{'environments','behaviour'}),
                         semantics='Real pending tasks now available' if key=='Tasks.Cancel' else 'Preserved'))
    return rows


def parity(base, api, properties):
    groups = read(base/'handoffs/backlog.json')['workPackages']
    actual = dict(calls=sorted(ns+'.'+f['name'] for ns,fs in api['namespaces'].items() for f in fs),
                  namespaces=sorted(api['namespaces']), properties=sorted(properties),
                  workPackages={w['id']:sorted(w['apis']) for w in groups},
                  workPackageProperties={w['id']:sorted(w['properties']) for w in groups},
                  assetKinds=sorted(api['enums']['FormaAssetKind']),
                  packs=sorted(p['id'] for p in read(base/'handoffs/official-packs-interfaces.json')['packages']),
                  experiences=sorted(x['package'] for x in read(base/'requirements/mappings.json') if 'package' in x),
                  **{k:sorted(v) for k,v in api['registry'].items()})
    require(len(groups)==18 and set(actual['workPackages']['WP-01'])==set(read(ROOT/'fixtures/working.json')),
            'Working call assignment drift')
    for source,target in [('workPackages','calls'),('workPackageProperties','properties')]:
        require(sorted(x for ids in actual[source].values() for x in ids)==actual[target],target+' ID drift')
    expected = read(ROOT/'fixtures/parity.json')
    for name,count in dict(calls=679,namespaces=91,properties=500,workPackages=18,workPackageProperties=18,assetKinds=21,
                           packs=22,experiences=30,events=115,hooks=40,slots=14,components=27).items():
        require(actual[name]==expected[name] and len(set(actual[name]))==count, name+' ID drift')
    return actual


def normalized(value):
    if isinstance(value,dict):
        return {k:normalized(v) for k,v in value.items() if not (k=='policy' and isinstance(v,str) and v.startswith('../handoffs/')) and k not in {
            'evidence','nativeStatus','mismatch','tests','acceptance','rejection','example','positiveTest',
            'negativeTest','instructions','consumerCall','exampleConsumer'}}
    if isinstance(value,list):
        return [normalized(v) for v in value]
    return value


def fingerprint(schemas):
    require(schemas.keys()==PUBLIC.keys(), 'Incomplete public schema set')
    canonical=json.dumps(normalized(schemas),sort_keys=True,ensure_ascii=False,
                         allow_nan=False,separators=(',',':')).encode()
    return hashlib.sha256(canonical).hexdigest()


def source_paths(base=BASE):
    result={}
    for name in PUBLIC:
        if name in ('bindings','properties','api','runtime','registry'):
            path=base/'generated'/(name+'.json')
        elif name=='packs':
            path=base/'handoffs/official-packs-interfaces.json'
        elif name=='bridge':
            path=base/'bridge/methods.json'
        elif name in ('development','diagnostics'):
            path=ROOT/'protocols/development/v1'/Path(PUBLIC[name]).name
        elif name=='serverRules':
            path=base/'server/rules.json'
        elif name=='semantics':
            path=base/'semantics.json'
        else:
            path=ROOT/PUBLIC[name]
        result[name]=path
    return result


def public(base=BASE):
    result={name:read(path) for name,path in source_paths(base).items()}
    result['bindings']['types']='../schemas/api.json'
    return result

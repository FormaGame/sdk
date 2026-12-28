"""Operator document checks for the isolated standalone candidate."""
import re
from pathlib import Path
from contract import read, require, distinct

BASE = Path(__file__).resolve().parents[1] / 'candidates/0.2.0'
WORD = r'[a-z][a-z0-9_]*'
KEY = WORD + r'(?:\.' + WORD + r')*'


def shape(value, rule, path='root'):
    if 'enum' in rule:
        require(value in rule['enum'], path)
    kind = rule['type']
    require(type(value) == {'array':list,'object':dict,'string':str,'integer':int}[kind], path)
    if kind == 'string' and 'pattern' in rule:
        require(re.fullmatch(rule['pattern'],value),path)
    if kind == 'integer':
        require(rule['minimum'] <= value <= rule['maximum'], path)
    if kind == 'array':
        for item in value:
            shape(item, rule['items'], path)
        distinct(value)
    if kind == 'object':
        require(set(rule.get('required', [])) <= value.keys(), path)
        for k, item in value.items():
            if 'propertyNames' in rule:
                require(re.fullmatch(rule['propertyNames']['pattern'], k) and len(k)<=128, k)
                require(not any(re.fullmatch('con|prn|aux|nul|com[1-9]|lpt[1-9]', s) or len(s)>63 for s in k.split('.')), k)
            child = rule.get('properties', {}).get(k, rule['additionalProperties'])
            require(child, path+'.'+k)
            shape(item, child, path+'.'+k)


def validate(doc):
    shape(doc, read(BASE / 'security.schema.json'))
    known=set(read(BASE.parents[1]/'proposals/v1/compatibility/capabilities.json'))
    require(set(doc['deny'])<=known,'Unknown policy capability')
    for entry in doc['resources'].values():
        for scope in [entry]+[entry.get(role,{}) for role in ('client','server','standalone')]:
            require(set(scope.get('allow',[])+scope.get('deny',[]))<=known,'Unknown policy capability')
    return doc


def effective(doc, resource, role, requested, available, ceiling, trusted=True):
    validate(doc)
    require(role in ('client','standalone','server'), role)
    known = set(read(BASE.parent.parent / 'proposals/v1/compatibility/capabilities.json'))
    require(set(requested) <= known, 'Unknown capability')
    if not trusted:
        return set()
    entry = doc['resources'].get(resource, {})
    local = entry.get(role, {})
    if doc['profile'] == 'legacy':
        base = {'log','commands','resources'}
        require(set(requested) <= base, 'Unsupported legacy capability')
    else:
        base = set(requested) & (set(entry.get('allow', [])) | set(local.get('allow', [])))
    return base.intersection(available, ceiling).difference(doc['deny'], entry.get('deny', []), local.get('deny', []))


def kind(value):
    return {str:'string',int:'integer',float:'number',bool:'boolean',list:'array',dict:'object'}.get(type(value))


def portable(value):
    entries = 0
    def size(v, depth):
        nonlocal entries
        if type(v) in (dict,list):
            entries += len(v)
            require(depth<=16 and entries<=1024, 'Container limit')
            if isinstance(v, list):
                require(len({kind(x) for x in v}) <= 1, 'Mixed array element kinds')
                return 5+sum(size(x,depth+1) for x in v)
            return 5+sum(size(k,depth+1)+size(x,depth+1) for k,x in v.items())
        if type(v) is str:
            return 5+len(v.encode())
        if type(v) is bool:
            return 2
        require(type(v) in (int,float) and abs(v)<=9007199254740991, 'Invalid configuration value')
        return 9
    require(size(value,1)<=65536, 'Configuration too large')


def check_value(rule, v):
    k = rule['kind']
    portable(v)
    require(kind(v)==k or (k=='number' and kind(v)=='integer'), 'type_mismatch')
    if 'enum' in rule:
        require(v in rule['enum'], 'Not an allowed choice')
    if k in ('integer','number'):
        require(rule.get('min',v)<=v<=rule.get('max',v), 'Outside range')
    if k=='array':
        for x in v:
            require(kind(x)==rule['items'], 'Incorrect element kind')


def snapshot(schema, layers, role):
    require(role in ('standalone','client','server'), role)
    require(isinstance(schema,dict) and isinstance(layers,dict), 'configuration documents')
    require(set(schema)=={'version','rules'} and type(schema['version']) is int and schema['version']>0, 'schema')
    rules = schema['rules']
    require(isinstance(rules, dict), 'rules')
    result = {}
    for key, rule in rules.items():
        require(re.fullmatch(KEY,key) and len(key)<=96 and not any(k.startswith(key+'.') for k in rules), key)
        require(isinstance(rule,dict) and set(rule)<={'kind','visibility','required','min','max','enum','items','fallback'}, key)
        k = rule.get('kind')
        require(k in ('number','integer','boolean','object','array','string') and rule.get('visibility') in ('public','server'), key)
        require(type(rule.get('required',False)) is bool, key)
        require(('items' in rule)==(k=='array') and rule.get('items','string') in ('string','number','integer','boolean','object'), key)
        for field in ('min','max'):
            if field in rule:
                require(k in ('integer','number') and kind(rule[field]) in ('integer','number'), key)
                portable(rule[field])
        if 'min' in rule and 'max' in rule:
            require(rule['min']<=rule['max'],key)
        if 'enum' in rule:
            require(k=='string' and isinstance(rule['enum'],list) and rule['enum'] and all(type(x) is str for x in rule['enum']),key)
            distinct(rule['enum'])
        if 'fallback' in rule:
            require(rule['visibility']=='public',key)
            check_value(rule,rule['fallback'])
            result[key]=rule['fallback']
    require(layers.keys()<={'defaults','overrides','environment','server'}, 'layer')
    def visit(node,prefix,layer):
        require(isinstance(node,dict),prefix)
        for part,v in node.items():
            require(re.fullmatch(WORD,part),part)
            key = prefix+part
            if key not in rules:
                require(any(k.startswith(key+'.') for k in rules), key)
                visit(v,key+'.',layer)
            else:
                rule=rules[key]
                require((layer=='server')==(rule['visibility']=='server'),key)
                check_value(rule,v)
                result[key]=v
    for name in ('defaults','overrides','environment','server'):
        if name not in layers or (name=='server' and role!='server'):
            continue
        doc=layers[name]
        require(isinstance(doc,dict) and set(doc)=={'version','values'} and type(doc['version']) is int and doc['version']==schema['version'],name)
        visit(doc['values'],'',name)
    for key,rule in rules.items():
        if rule.get('required') and (role=='server' or rule['visibility']=='public'):
            require(key in result,key)
    portable(result)
    return result


def lookup(schema, values, role, key, *fallback):
    require(role in ('standalone','client','server') and len(fallback)<=1, 'invalid_arguments')
    require(isinstance(key,str) and re.fullmatch(KEY,key) and len(key)<=96, 'invalid_arguments')
    rule=schema['rules'].get(key)
    if fallback:
        portable(fallback[0])
        if rule and (rule['visibility']=='public' or role=='server'):
            check_value(rule,fallback[0])
    visible = key in values and (not rule or role=='server' or rule['visibility']=='public')
    require(visible or fallback, 'missing_key')
    from copy import deepcopy
    return deepcopy(values[key] if visible else fallback[0])


if __name__=='__main__':
    import sys
    validate(read(Path(sys.argv[1])))
    print('Policy valid')

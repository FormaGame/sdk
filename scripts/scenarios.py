"""Feed one isolated scenario per process to an explicitly supplied test adapter."""
import argparse
import json
import subprocess
from pathlib import Path

from contract import distinct, references, read, require, unique

def validate_cases(cases,calls,capabilities):
    distinct([s['id'] for s in cases])
    require({s['api'] for s in cases}==calls.keys(),'Scenario coverage')
    for s in cases:
        require(s['revision']=='1.0.0-1' and s['role']=='standalone' and s['features']==['core'],s['id'])
        require(set(s['grants'])<=set(s['requested'])<=set(capabilities),s['id'])
        require(s['resources'][0]=='test.owner' and s['expect']['cleanup']==dict(handles=0,callbacks=0,jobs=0,states=0),s['id'])
        distinct(s['requested'])
        distinct(s['grants'])
        require(isinstance(s['expect']['events'],list) and isinstance(s['expect']['mutations'],dict),s['id'])
        initial=s['initial']
        require(set(initial)<={'config','provider','locale','locales'},s['id'])
        if 'provider' in initial:
            provider=initial['provider']
            require(provider['state'] in ('running','unrelated','stopping') and
                    provider['direct'] is (provider['state']!='unrelated'),s['id'])
            provided=references(provider['script'],calls)
            require({calls[k]['capability'] for k in provided}<=set(provider['grants'])<=set(capabilities),s['id'])
            require('test.provider' in s['resources'],s['id'])
        used=set()
        clock=0
        for step in s['operations']:
            op=step['op']
            require(op in ('lua','tick','start','stop','reload','foreign','job','revoke'),s['id'])
            if op=='revoke':
                require(step['value'] in s['grants'],s['id'])
            if op=='tick':
                require(type(step['value']) is int and step['value']>=clock,s['id'])
                clock=step['value']
            if op=='lua':
                used.update(references(step['source'],calls))
        require(s['api'] in used and {calls[k]['capability'] for k in used}<=set(s['requested']),s['id'])


def syntax(base,compiler):
    import subprocess
    for s in read(base/'conformance/scenarios.json'):
        sources=[op['source'] for op in s['operations'] if op['op']=='lua']
        if 'provider' in s['initial']:
            sources.append(s['initial']['provider']['script'])
        for source in sources:
            subprocess.run([compiler,'-p','-'],input=source.encode(),check=True)



def compare(expected, actual, path):
    require(type(actual) is type(expected), path + ' type mismatch')
    if isinstance(expected, dict):
        require(expected.keys() == actual.keys(), path + ' fields')
        for key, value in expected.items():
            compare(value, actual[key], path + '.' + key)
    elif isinstance(expected, list):
        require(len(expected) == len(actual), path + ' length')
        for index, value in enumerate(expected):
            compare(value, actual[index], f'{path}[{index}]')
    else:
        require(expected == actual, path + ' value')


def check_result(case, actual):
    expected = dict(case['expect'], id=case['id'], steps=['passed'] * len(case['operations']))
    compare(expected, actual, case['id'])
    for count in actual['cleanup'].values():
        require(type(count) is int and count >= 0, 'Invalid cleanup count')


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('adapter',help='Trusted executable accepting JSON on stdin')
    parser.add_argument('--timeout',type=int,default=30)
    args=parser.parse_args()
    base=Path(__file__).resolve().parents[1]/'contract/v1'
    api=read(base/'generated/api.json')
    cases=read(base/'conformance/scenarios.json')
    validate_cases(cases,{ns+'.'+f['name']:f for ns,fs in api['namespaces'].items() for f in fs if ns+'.'+f['name'] in {c['api'] for c in cases}},api['capabilities'])
    failures=0
    for case in cases:
        try:
            proc=subprocess.run([args.adapter],input=json.dumps(case).encode(),stdout=subprocess.PIPE,
                                check=True,timeout=args.timeout)
            check_result(case,json.loads(proc.stdout, object_pairs_hook=unique))
            print(case['id'],'adapter assertions passed')
        except (SystemExit,subprocess.SubprocessError,ValueError) as error:
            print(case['id'],error)
            failures+=1
    raise SystemExit(bool(failures))

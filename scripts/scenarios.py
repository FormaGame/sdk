"""Feed one isolated scenario per process to an explicitly supplied test adapter."""
import argparse
import json
import subprocess
from pathlib import Path

import candidate
from contract import read, require, unique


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
    base=Path(__file__).resolve().parents[1]/'candidates/0.2.0'
    api=read(base/'generated/api.json')
    cases=read(base/'conformance/scenarios.json')
    candidate.validate_cases(cases,{ns+'.'+f['name']:f for ns,fs in api['namespaces'].items()
                                    for f in fs},api['capabilities'])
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

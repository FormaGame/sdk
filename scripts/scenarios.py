"""Feed one isolated scenario per process to an explicitly supplied test adapter."""
import argparse
import json
import subprocess
from pathlib import Path

import candidate
from contract import read, require


def check_result(case, actual):
    require(actual.get('id') == case['id'], 'Case ID mismatch')
    require(actual.get('steps') == ['passed']*len(case['operations']), 'Missing or failed step')
    for field in ('events','mutations','cleanup'):
        require(case['expect'][field] == actual.get(field), case['id']+' '+field)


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
            check_result(case,json.loads(proc.stdout))
            print(case['id'],'adapter assertions passed')
        except (SystemExit,subprocess.SubprocessError,ValueError) as error:
            print(case['id'],error)
            failures+=1
    raise SystemExit(bool(failures))

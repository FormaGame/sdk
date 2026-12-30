"""Record static role checks and outstanding native observations. Never synthesize native results."""
import subprocess
import sys
from contract import read, require, dump
from framework import ROOT, BASE, fingerprint, public
from runtime_contract import matrix


def main():
    subprocess.run([sys.executable,str(ROOT/'scripts/generate.py'),'--check'],check=True)
    public_set=public()
    bindings=public_set['bindings']['bindings']
    ids=read(BASE/'generated/ids.json')
    scenarios=read(BASE/'generated/role-scenarios.json')
    cases=read(BASE/'conformance/cases.json')
    properties=public_set['properties']['properties']
    observations=list(matrix(bindings,public_set['registry'],cases,properties))
    roles={}
    for role in public_set['api']['environments']:
        allowed=sorted(k for k,b in bindings.items() if role in b['environments'])
        passed=sorted(s['api'] for s in scenarios if s['environment']==role)
        require(allowed==passed,'Role scenario mismatch '+role)
        blocked=sorted(k for k,_ in observations if role in k.split('/'))
        roles[role]=dict(sdkPassed=passed,sdkFailed=[],sdkBlocked=[],
            propertiesPassed=sorted(p['id'] for p in properties if role in p['roles']),
            unsupported=sorted(set(bindings)-set(allowed)),
            nativePassed=[],nativeFailed=[],nativeUnverified=blocked)
        print(role,len(allowed),'static calls,',len(blocked),'unverified native probes')
    require(sum(len(r['nativeUnverified']) for r in roles.values())==len(observations),'Probe partition')
    result=dict(version='1.0.0',contract=fingerprint(public_set),scope='SDK structural checks only',
                ids=ids,roles=roles,standaloneFixtureIds=[s['id'] for s in read(BASE/'conformance/scenarios.json')],
                externalDependencies=['CLI.sdk.install','CLI.sdk.link','CLI.linked.check','Win64','Mac.native','dedicated.server'])
    directory=ROOT/'dist'
    directory.mkdir(exist_ok=True)
    require(directory.resolve()==directory,'Unsafe output directory')
    path=directory/'framework-results.json'
    require(not path.is_symlink() and (not path.exists() or path.stat().st_nlink==1),'Unsafe report')
    path.write_bytes(dump(result).encode())


if __name__=='__main__':
    main()

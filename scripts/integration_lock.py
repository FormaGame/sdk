"""Pinned SDK 01 distribution, engineering lock and GitHub artifact metadata."""
import hashlib
import json
import re
import shutil

import package
import feedback
from contract import require, unique
from framework import ROOT, fingerprint, public

SDK='0b2f3c309419ea5ead47d8eec51a27ebf7aeb620'
FP='ad046f15d70cdcfa1028c1be59e0c8ca17897354c8ab6a79292c47a3414921cc'
RECEIPT='fe0727a06fcf035ddf7ff4f9c8b9b39574650fc35971b07433b6a90d779ede7b'
PINS={
    'forma-sdk-1.0.0.zip':'43e2aec6b620ead218c827b954d1d695e4b3fb516c205afa5dcd6514d3eaa035',
    'manifest.json':'891985d385a7b5b8bed89f1673aa4d2ed8bfcdbef266bced75b6c26b0c01da0d',
    'manifest.sig':'6d1eb9538a88ddb6177beceb826cab5126c0bba46c2d4e8b14820e5f3fcf6f34',
    'checksums.sha256':'15e6c191a7b274cad121cac5d77b767d622f344b0f83c6cf02e1758512c5cbba',
}
PROFILES={'cli':'CLI','editor':'Editor','native':'Development','shipping':'Shipping','network':'Dedicated'}
DIGEST=r'[0-9a-f]{64}'
REV=r'[0-9a-f]{40}'


def file_hash(path):
    require(path.is_file() and not path.is_symlink(),'Missing regular file '+str(path))
    h=hashlib.sha256()
    with path.open('rb') as f:
        for chunk in iter(lambda:f.read(1024*1024),b''):
            h.update(chunk)
    return h.hexdigest()


def encode(data):
    return (json.dumps(data,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def load_pinned(path,digest):
    raw=package.bounded(path,128*package.MIB)
    require(re.fullmatch(DIGEST,digest or '') and package.digest(raw)==digest,'Untrusted document '+str(path))
    return json.loads(raw.decode('utf8'),object_pairs_hook=unique,
                      parse_constant=lambda x:require(False,'Invalid constant'))


def validate_assets(folder):
    key=(ROOT/'distribution/fixtures/public.key').read_text().strip()
    require(not folder.is_symlink(),'Artifact directory')
    m=package.verify(folder,key,fixture=True)
    require(m['source']['commit']==SDK and all(file_hash(folder/n)==v for n,v in PINS.items()),
            'Wrong SDK revision or artifact')
    require(fingerprint(public())==FP and (ROOT/'compatibility/fingerprint.sha256').read_text().strip()==FP,
            'Public fingerprint drift')


def resolved(document):
    lock=baseline()
    require(type(document)==dict and document.keys()<=lock['builds'].keys(),'Unknown build')
    for key,values in document.items():
        require(type(values)==dict and values.keys()<={'revision','buildId','binarySha256','runnerSha256','unrealRevision','peerBuild'},key)
        lock['builds'][key].update(values)
    validate_lock(lock)
    return lock


def baseline():
    require(fingerprint(public())==FP,'Wrong public fingerprint')
    builds={}
    for platform in ['Mac','Win64']:
        for profile,config in PROFILES.items():
            builds[platform+'-'+profile]=dict(platform=platform,configuration=config,
                adapter='native' if profile=='editor' else profile,
                producer='cli' if profile=='cli' else 'forma',revision=None,buildId=None,
                binarySha256=None,runnerSha256=None,unrealRevision=None,peerBuild=None)
    return dict(schema=1,sdk=dict(version='1.0.0',revision=SDK,fingerprint=FP,artifacts=PINS,
                receiptSha256=RECEIPT,buildId=PINS['forma-sdk-1.0.0.zip']),
                protocol=dict(manifest=1,lock=1,developer=[1,2],extension=feedback.PROFILE,
                    extensionSha256=file_hash(feedback.OUT/'diagnostics.schema.json')),
                trust='internal-fixture',releaseEligible=False,builds=builds,
                suiteSha256=package.digest(encode({name:file_hash(ROOT/name) for name in [
                    'integration/gates.json','integration/policies.json','scripts/probes.py','scripts/development.py','scripts/scenarios.py',
                    'scripts/creator.py','scripts/property_values.py','protocols/development/v2/diagnostics.md',
                    'protocols/development/v2/clarifications.md','protocols/development/v2/clarifications.exchange.json',
                    'scripts/integration.py','scripts/integration_lock.py','scripts/feedback.py','scripts/consent.py',
                    'scripts/runtime_contract.py','contract/v1/conformance/cases.json',
                    'contract/v1/conformance/scenarios.json','contract/v1/conformance/property-values.json',
                    'contract/v1/generated/role-scenarios.json','fixtures/consent.json']})))


def validate_lock(lock):
    ref=baseline()
    fields={'revision','buildId','binarySha256','runnerSha256','unrealRevision','peerBuild'}
    require(set(lock)==set(ref) and set(lock['builds'])==set(ref['builds']),'Wrong profiles')
    ids=set()
    for name,b in lock['builds'].items():
        if all(b.get(k) is None for k in fields):
            continue
        for k,pattern in [('revision',REV),('buildId',r'[A-Za-z0-9_.-]{1,128}'),('binarySha256',DIGEST)]:
            require(isinstance(b[k],str) and re.fullmatch(pattern,b[k]),name+' incomplete '+k)
        require(b['buildId'] not in ids,'Duplicate build ID')
        ids.add(b['buildId'])
        if b['adapter']=='cli':
            require(b['unrealRevision'] is None and b['runnerSha256'] is None,'CLI metadata')
        else:
            require(re.fullmatch(REV,b['unrealRevision'] or '') and re.fullmatch(DIGEST,b['runnerSha256'] or ''),
                    'Missing engine or runner pin')
        if b['adapter']=='network':
            peer=b['platform']+'-native'
            p=lock['builds'][peer]
            require(b['peerBuild']==peer and p['buildId'] and p['unrealRevision']==b['unrealRevision']
                    and p['revision']==b['revision'],'Unresolved or mixed network peer')
        else:
            require(b['peerBuild'] is None,'Unexpected peer')
        ref['builds'][name].update({k:b[k] for k in fields})
    require(encode(lock)==encode(ref),'Mixed contract, profiles or tooling')


def artifact(destination,source=None):
    """Reproduce the reviewed distribution even on a newer tooling commit."""
    entries,key=package.assets(*package.build(SDK))
    require({n:package.digest(v) for n,v in entries.items()}==PINS,'01 byte drift')
    if source:
        validate_assets(source)
    require(destination.absolute()==destination.resolve() and (ROOT/'dist') in destination.resolve().parents,
            'Fresh SDK dist destination required')
    destination.mkdir(parents=True,exist_ok=False)
    folder=destination/'internal/1.0.0'
    package.write(folder,entries)
    validate_assets(folder)
    lock=baseline()
    (destination/'integration.lock.json').write_bytes(encode(lock))
    (destination/'fingerprint.sha256').write_bytes((FP+'\n').encode())
    (destination/'source.json').write_bytes(encode(dict(repository='FormaGame/sdk',sdkRevision=SDK,
        toolingRevision=package.git('rev-parse','HEAD'),internalOnly=True,checksums=PINS)))
    for path in [feedback.OUT/('diagnostics.'+ext) for ext in ('md','schema.json','exchange.json')]+[
        feedback.OUT/'clarifications.md',feedback.OUT/'clarifications.exchange.json']:
        shutil.copyfile(path,destination/path.name)
    print('Verified pinned engineering SDK',file_hash(destination/'integration.lock.json'))

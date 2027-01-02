"""Current distribution and isolated Windows 06 replay, engineering lock and GitHub artifact metadata."""
from pathlib import Path
import hashlib
from functools import lru_cache
from copy import deepcopy
import json
import re
import shutil

import package
import feedback
from contract import require, unique
from framework import ROOT, fingerprint, public

SDK='0b2f3c309419ea5ead47d8eec51a27ebf7aeb620'
FP=feedback.FP
ARCHIVED_FP='ad046f15d70cdcfa1028c1be59e0c8ca17897354c8ab6a79292c47a3414921cc'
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


@lru_cache(maxsize=2)
def current(revision):
    entries,key=package.assets(*package.build(revision))
    return dict(version='1.0.0',revision=revision,fingerprint=FP,
                artifacts={n:package.digest(v) for n,v in entries.items()},
                buildId=package.digest(entries['forma-sdk-1.0.0.zip']),receiptSha256=None)


def distribution(replay):
    if replay:
        return dict(version='1.0.0',revision=SDK,fingerprint=ARCHIVED_FP,artifacts=PINS,
                    receiptSha256=RECEIPT,buildId=PINS['forma-sdk-1.0.0.zip'])
    return deepcopy(current(package.git('rev-parse','HEAD')))


def validate_assets(folder,replay=False):
    sdk=distribution(replay)
    key=(ROOT/'distribution/fixtures/public.key').read_text().strip()
    require(not folder.is_symlink(),'Artifact directory')
    m=package.verify(folder,key,fixture=True,replay06=replay)
    require(m['source']['commit']==sdk['revision'] and all(file_hash(folder/n)==v for n,v in sdk['artifacts'].items()),
            'Wrong SDK revision or artifact')
    require(fingerprint(public())==FP and (ROOT/'compatibility/fingerprint.sha256').read_text().strip()==FP,
            'Public fingerprint drift')


def resolved(document,replay=False):
    lock=baseline(replay)
    require(type(document)==dict and document.keys()<=lock['builds'].keys(),'Unknown build')
    for key,values in document.items():
        require(type(values)==dict and values.keys()<={'revision','buildId','binarySha256','runnerSha256','unrealRevision','peerBuild','engine','patchSha256','receiptSha256'},key)
        lock['builds'][key].update(values)
    validate_lock(lock)
    return lock


def baseline(replay=False):
    require(fingerprint(public())==FP,'Wrong public fingerprint')
    builds={}
    for platform in ['Mac','Win64']:
        for profile,config in PROFILES.items():
            builds[platform+'-'+profile]=dict(platform=platform,configuration=config,
                adapter='native' if profile=='editor' else profile,
                producer='cli' if profile=='cli' else 'forma',revision=None,buildId=None,
                binarySha256=None,runnerSha256=None,unrealRevision=None,peerBuild=None,engine=None,patchSha256=None,receiptSha256=None)
    return dict(schema=2,replay06=replay,sdk=distribution(replay),
                protocol=dict(manifest=1,lock=1,developer=[1,2],serverManagement=None if replay else 1,extension=feedback.PROFILE,
                    extensionSha256=file_hash(feedback.OUT/'diagnostics.schema.json')),
                trust='internal-fixture',releaseEligible=False,builds=builds,
                suiteSha256=package.digest(encode({name:file_hash(ROOT/name) for name in [
                    'integration/windows06.json','integration/reported07.json','integration/reported08.json','integration/reported08G.json','scripts/shipping.py',
                    'scripts/deployment.py','scripts/deployment_fixtures.py','tests/test_deployment.py',
                    'scripts/server.py','scripts/server_schema.py','scripts/server_runtime.py',
                    'scripts/server_fixtures.py','scripts/server_delivery.py','scripts/admission.py','tests/test_admission.py',
                    'fixtures/rollback/shop/client/main.lua','fixtures/rollback/shop/package.toml','tests/test_runtime_decisions.py','tests/test_network08.py','integration/network08.json',
                    'scripts/package.py','scripts/preflight.py','scripts/framework.py','scripts/contract.py',
                    'integration/gates.json','integration/policies.json','scripts/probes.py','scripts/development.py','scripts/scenarios.py',
                    'scripts/creator.py','scripts/property_values.py','protocols/development/v2/diagnostics.md',
                    'protocols/development/v2/clarifications.md','protocols/development/v2/clarifications.exchange.json',
                    'scripts/integration.py','scripts/integration_lock.py','scripts/feedback.py','scripts/consent.py',
                    'scripts/runtime_contract.py','contract/v1/conformance/cases.json',
                    'contract/v1/conformance/scenarios.json','contract/v1/conformance/property-values.json',
                    'contract/v1/generated/role-scenarios.json','fixtures/consent.json']})))


def validate_lock(lock):
    require(type(lock)==dict and type(lock.get('replay06'))==bool,'Expected schema 2 lock')
    ref=baseline(lock['replay06'])
    reviewed=package.parse((ROOT/'integration/windows06.json').read_bytes())
    historical={b['binarySha256'] for b in reviewed.values()}
    historical.update(b['sha256'] for b in package.parse((ROOT/'integration/reported07.json').read_bytes())['builds'])
    historical.update(b['sha256'] for b in package.parse((ROOT/'integration/reported08.json').read_bytes())['builds'])
    if lock['replay06']:
        for name,values in reviewed.items():
            ref['builds'][name].update(values)
        require(encode(ref)==encode(lock),'Unreviewed historical producer')
    fields={'revision','buildId','binarySha256','runnerSha256','unrealRevision','peerBuild','engine','patchSha256','receiptSha256'}
    require(set(lock)==set(ref) and set(lock['builds'])==set(ref['builds']),'Wrong profiles')
    ids=set()
    for name,b in lock['builds'].items():
        if all(b.get(k) is None for k in fields):
            continue
        for k,pattern in [('revision',REV),('buildId',r'[A-Za-z0-9_.-]{1,128}'),('binarySha256',DIGEST)]:
            require(isinstance(b[k],str) and re.fullmatch(pattern,b[k]),name+' incomplete '+k)
        require(b['buildId'] not in ids,'Duplicate build ID')
        ids.add(b['buildId'])
        require(lock['replay06'] or b['binarySha256'] not in historical,'Historical executable cannot attest current SDK')
        for field in ('receiptSha256','patchSha256'):
            require(b[field] is None or re.fullmatch(DIGEST,b[field]),'Invalid '+field)
        engine=b['engine']
        if b['adapter']=='cli':
            require(engine is None,'CLI cannot identify an engine')
            require(b['unrealRevision'] is None and b['runnerSha256'] is None,'CLI metadata')
        else:
            require(re.fullmatch(DIGEST,b['runnerSha256'] or ''),'Missing adapter pin')
            require(type(engine)==dict and set(engine)=={'distribution','version','changelist','metadata'}
                    and engine['distribution'] in ('installed','source')
                    and re.fullmatch(r'[0-9]+\.[0-9]+\.[0-9]+',engine['version'])
                    and type(engine['changelist'])==int and engine['changelist']>=0
                    and re.fullmatch(r'[A-Za-z0-9.+_/-]{1,180}',engine['metadata']),'Invalid engine provenance')
            if engine['distribution']=='installed':
                require(engine['changelist']>0 and b['unrealRevision'] is None and b['adapter']!='network'
                        and engine['metadata'].startswith(engine['version']+'-'+str(engine['changelist'])+'+'),
                        'Installed engine needs exact launcher metadata and no source revision')
            else:
                require(re.fullmatch(REV,b['unrealRevision'] or ''),'Missing engine source pin')
        if b['adapter']=='network':
            peer=b['platform']+'-native'
            p=lock['builds'][peer]
            require(b['peerBuild']==peer and p['buildId'] and p['unrealRevision']==b['unrealRevision']
                    and p['engine']==engine and p['patchSha256']==b['patchSha256'] and p['revision']==b['revision'],'Unresolved or mixed network peer')
        else:
            require(b['peerBuild'] is None,'Unexpected peer')
        ref['builds'][name].update({k:b[k] for k in fields})
    require(encode(lock)==encode(ref),'Mixed contract, profiles or tooling')


def artifact(destination,source=None):
    sdk=distribution(False)
    entries,key=package.assets(*package.build(sdk['revision']))
    require({n:package.digest(v) for n,v in entries.items()}==sdk['artifacts'],'Distribution drift')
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
    (destination/'source.json').write_bytes(encode(dict(repository='FormaGame/sdk',sdkRevision=sdk['revision'],
        toolingRevision=package.git('rev-parse','HEAD'),internalOnly=True,checksums=sdk['artifacts'])))
    for path in [feedback.OUT/('diagnostics.'+ext) for ext in ('md','schema.json','exchange.json')]+[
        feedback.OUT/'clarifications.md',feedback.OUT/'clarifications.exchange.json']:
        shutil.copyfile(path,destination/path.name)
    for name in ['integration/09D-consumers.md','integration/09D-migration.json','integration/windows06.json','integration/network08.json','integration/reported07.json','integration/reported08.json','integration/reported08G.json',
                 'integration/windows06.md','integration/maintenance.md','contract/v1/handoffs/networking.md']:
        shutil.copyfile(ROOT/name,destination/Path(name).name)
    if not package.git('status','--porcelain'):
        import server_fixtures
        (destination/'09D-lock.json').write_bytes(package.encode(server_fixtures.lock(folder)))
    print('Verified pinned engineering SDK',file_hash(destination/'integration.lock.json'))

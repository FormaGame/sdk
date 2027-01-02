"""Build or independently verify one Forma SDK distribution."""
import argparse
import base64
import hashlib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import zipfile

from contract import read, require, unique
from policy import shape

ROOT = Path(__file__).resolve().parents[1]
SCHEMA = ROOT / 'distribution/manifest.schema.json'
MIB = 1024 * 1024
from preflight import executable
from framework import PUBLIC, VERSION, BASE, fingerprint, public

INCLUDED = {
    'VERSION':'VERSION', 'README.md':'distribution/README.md',
    'compatibility/runtime.json':'compatibility/runtime.json',
    'compatibility/server.json':'compatibility/server.json',
    'compatibility/fingerprint.sha256':'compatibility/fingerprint.sha256',
    'lua/library/forma.lua':'lua/library/forma.lua',
    'lua/forma_math.lua':'contract/v1/lua/forma_math.lua',
    'webui/forma.d.ts':'contract/v1/generated/forma.d.ts',
    'specs/api.md':'specs/api.md', 'specs/runtime.md':'specs/runtime.md',
    'specs/migration.md':'contract/v1/handoffs/migration.md',
    'specs/simulation.md':'contract/v1/specs/simulation.md',
    'descriptors/work-packages.json':'contract/v1/handoffs/backlog.json',
    'conformance/cases.json':'contract/v1/conformance/cases.json',
    'handoffs/claude-code.md':'contract/v1/handoffs/claude-code.md',
    'handoffs/framework.md':'contract/v1/handoffs/framework.md',
    'handoffs/security.md':'contract/v1/handoffs/security.md',
    'handoffs/foundation.md':'contract/v1/handoffs/foundation.md',
    'protocols/development/v2/README.md':'protocols/development/v2/README.md',
    'fixtures/path-map.json':'fixtures/path-map.json',
    'protocols/development/v1/README.md':'protocols/development/v1/README.md',
    'handoffs/cli-integration.md':'contract/v1/handoffs/cli-integration.md',
    'fixtures/ids.json':'contract/v1/generated/ids.json',
    'fixtures/reconciliation.json':'contract/v1/generated/reconciliation.json',
    'fixtures/consent.json':'fixtures/consent.json',
    'fixtures/scenarios.json':'contract/v1/conformance/scenarios.json',
    'fixtures/boundaries.json':'fixtures/boundaries.json',
    'fixtures/property-values.json':'contract/v1/conformance/property-values.json',
}
for path in ('experience.toml','packages/hello/package.toml','packages/hello/client/main.lua'):
    INCLUDED['examples/first-project/'+path]='examples/first-project/'+path
INCLUDED['specs/server.md']='contract/v1/server/README.md'
INCLUDED['handoffs/server-consumers.json']='integration/09D-consumers.json'
INCLUDED['specs/admission.md']='contract/v1/server/admission.md'
for path in ('admission.json','moderation.json','providers.json','publisher.json','publisher.sig',
             'verified/server.toml','invalid-identity.toml','artifact.json','artifact.sig','client.forma.b64','content.json','content.sig',
             'control.json','invalid.json','maintenance.json',
             'two-player/operator/config/demo.echo/rules.json',
             'two-player/operator/config/demo.echo/server.json',
             'two-player/operator/selection.json',
             'two-player/experience/resources/demo.echo/package.toml',
             'two-player/experience/resources/demo.echo/client/main.lua',
             'two-player/experience/resources/demo.echo/shared/topic.lua',
             'two-player/experience/resources/demo.echo/server/main.lua',
             'server.zip.b64','greybox/server.toml','two-player/server.toml',
             'two-player/operator/access.json','two-player/operator/security.json','two-player/operator/network.json',
             'two-player/experience/experience.toml','two-player/experience/forma.lock',
             'two-player/experience/packages/echo/package.toml','two-player/experience/packages/echo/client/main.lua',
             'two-player/experience/packages/echo/shared/topic.lua','two-player/experience/packages/echo/server/main.lua'):
    INCLUDED['fixtures/server/'+path]='fixtures/server/'+path
INCLUDED['specs/deployment.md']='contract/v1/server/deployment.md'
for name in ('recipe greybox multiple remote existing settings chat clothing environment inventory plan '
             'progress result localDevelopment transaction rejected').split()+['remote.sig','voting.lock']:
    path='fixtures/server/deployment/'+(name if '.' in name else name+'.json')
    INCLUDED[path]=path
ALLOWED = set(INCLUDED) | set(PUBLIC.values())
REPO = 'FormaGame/sdk'


def digest(data):
    return hashlib.sha256(data).hexdigest()


def encode(obj):
    return (json.dumps(obj, sort_keys=True, indent=2, allow_nan=False) + '\n').encode()


def parse(data):
    return json.loads(data.decode('utf8'), object_pairs_hook=unique,
                      parse_constant=lambda x: require(False, x))


def bounded(path, maximum):
    require(path.is_file() and not path.is_symlink() and path.stat().st_size <= maximum, path)
    with path.open('rb') as stream:
        data = stream.read(maximum + 1)
    require(0 < len(data) <= maximum, path)
    return data


def manifest_check(m):
    shape(m, read(SCHEMA))
    require(m['version']==m['contract_version']==VERSION, 'Wrong framework version')
    require(m['source']['tag'] in ('','v'+VERSION), 'Tag mismatch')
    require(m['archive']['filename']=='forma-sdk-'+VERSION+'.zip','Filename mismatch')
    require(m['compatibility']==dict(runtime='^'+VERSION,cli='^'+VERSION),'Compatibility mismatch')


def files():
    entries={}
    for name,src in INCLUDED.items():
        path=ROOT/src
        require(path.resolve()==path, 'Symlink in '+src)
        text=bounded(path,4*MIB).decode('utf8').replace('\r\n','\n')
        if name.endswith('.md'):
            text=text.replace('../contract/v1/handoffs/framework.md','../handoffs/framework.md')
            if name.startswith('protocols/development/v1/'):
                text=re.sub(r'\[([^\]]+)\]\([^)]+\)',r'\1',text)
            text=re.sub(r'\[([^\]]+)\]\((?:\.\./|\.\./\.\./)[^)]+\)',r'\1',text)
        entries[name]=text.encode()
    for name,value in public().items():
        entries[PUBLIC[name]]=json.dumps(value,ensure_ascii=False,separators=(',',':'),allow_nan=False).encode()
    require(all(not re.search(rb'/Users/|/home/|[A-Za-z]:[/\\]Users|-----BEGIN .*PRIVATE KEY',b) for b in entries.values()),
            'Nonportable content')
    return entries


def archive(entries, *, resource=False):
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, 'w', allowZip64=False) as z:
        for name, data in sorted(entries.items()):
            info = zipfile.ZipInfo(name, (1980,1,1,0,0,0))
            if resource:
                info.create_version = info.extract_version = 10  # CLI stored .forma entries
            info.create_system = 3
            info.external_attr = 0o100644 << 16
            z.writestr(info, data)
    return buf.getvalue()


def unpack(data, m, *, replay06=False):
    a = m['archive']
    require(len(data) == a['size'] <= 8*MIB and digest(data) == a['sha256'], 'Archive size or digest')
    if replay06:
        from integration_lock import PINS
        require(digest(data)==PINS['forma-sdk-1.0.0.zip'],'Expected immutable SDK 01 bytes')
        with zipfile.ZipFile(io.BytesIO(data)) as z:
            return {k:z.read(k) for k in z.namelist()}
    allowed = ALLOWED
    result = {}
    with zipfile.ZipFile(io.BytesIO(data)) as z:
        require(z.namelist() == sorted(allowed), 'Unexpected ZIP paths or entries')
        for entry in z.infolist():
            limit = 4*MIB
            require(entry.compress_type == 0 and entry.file_size == entry.compress_size
                    and 0 < entry.file_size <= limit, 'Invalid ZIP method or size')
            content = z.read(entry)
            require('\r' not in content.decode('utf8'), 'Expected UTF-8 LF')
            result[entry.filename] = content
    require(archive(result) == data, 'Noncanonical ZIP')
    version = m['contract_version']
    require(result['VERSION'] == (version+'\n').encode(), 'Invalid VERSION')
    api = parse(result['schemas/api.json'])
    require(api['version']==VERSION and api['lua']=='5.4' and api['environments']==['standalone','client','server'],
            'API mismatch')
    require(result['lua/library/forma.lua'].startswith(b'---@meta'), 'Invalid declarations')
    schemas={name:parse(result[path]) for name,path in PUBLIC.items()}
    identity=fingerprint(schemas)
    require(result['compatibility/fingerprint.sha256']==(identity+'\n').encode(), 'Schema fingerprint mismatch')
    require(parse(result['compatibility/runtime.json'])==dict(version=VERSION, lua='5.4',
            environments=api['environments'],runtime='^'+VERSION,fingerprint=identity),'Runtime mismatch')
    require(parse(result['compatibility/server.json'])==dict(framework=VERSION,fingerprint=identity,
            management=1,profile=1,network=1,artifact=1,content=1,manifest=1,lock=1,
            schemas=sorted(name[7:] for name in PUBLIC if name.startswith('server.')),
            runtimeEvidenceRequired=True),'Server compatibility mismatch')
    return result


def build(commit,production=False):
    data=archive(files())
    # Manifest v1 retains its fixed wire channel for installer interoperability.
    m=dict(schema=1,name='forma-sdk',version=VERSION,contract_version=VERSION,channel='stable',lua='5.4',
           compatibility=dict(runtime='^'+VERSION,cli='^'+VERSION),
           archive=dict(filename='forma-sdk-'+VERSION+'.zip',size=len(data),sha256=digest(data)),
           source=dict(repository=REPO,commit=commit,tag='v'+VERSION if production else ''))
    manifest_check(m)
    unpack(data,m)
    return m,data


def key_id(public):
    raw = base64.b64decode(public, validate=True)
    require(len(raw)==32 and base64.b64encode(raw).decode()==public, 'Invalid public key')
    return digest(raw)


def crypto(mode, data, *args):
    env = os.environ.copy()
    if mode != 'release':
        env.pop('SDK_SIGNING_KEY', None)
    result = subprocess.run([executable('node','SDK signing and verification'), str(ROOT/'scripts/sdk-sign.cjs'), mode, *args],
                            input=data, stdout=subprocess.PIPE, stderr=subprocess.PIPE, env=env)
    require(result.returncode == 0, 'SDK signing or verification failed')
    return result.stdout.decode()


def assets(m, data, production=False):
    body = encode(m)
    if production:
        pinned = os.environ.get('SDK_SIGNING_PUBLIC_KEY')
        require(pinned and os.environ.get('SDK_SIGNING_KEY'), 'Missing release signing configuration')
        pub, sig = crypto('release', body, pinned).split()
    else:
        pub, sig = crypto('fixture', body).split()
    sidecar = encode(dict(schema=1,algorithm='Ed25519',key_id=key_id(pub),signature=sig))
    result = {m['archive']['filename']:data,'manifest.json':body,'manifest.sig':sidecar}
    result['checksums.sha256'] = checksums(result)
    return result, pub


def checksums(entries):
    return ''.join(digest(entries[n])+'  '+n+'\n' for n in sorted(entries)
                   if n!='checksums.sha256').encode()


def verify(directory, public, fixture=False, extract=None, *, replay06=False):
    require(not replay06 or (fixture and extract is None),'Replay verification only')
    require((public==(ROOT/'distribution/fixtures/public.key').read_text().strip()) == fixture,
            'Wrong trust root')
    body = bounded(directory/'manifest.json', 16384)
    side = parse(bounded(directory/'manifest.sig', 1024))
    require(type(side) is dict and set(side)=={'schema','algorithm','key_id','signature'}
            and type(side['schema']) is int and side['schema']==1 and side['algorithm']=='Ed25519'
            and side['key_id']==key_id(public) and isinstance(side['signature'],str), 'Invalid signature metadata')
    crypto('verify', body, public, side['signature'])
    m = parse(body)
    manifest_check(m)
    require(m['source']['tag']==('' if fixture else 'v'+VERSION), 'Trust profile mismatch')
    name = m['archive']['filename']
    entries = {name:bounded(directory/name,8*MIB), 'manifest.json':body,
               'manifest.sig':bounded(directory/'manifest.sig',1024)}
    require({p.name for p in directory.iterdir()} == set(entries)|{'checksums.sha256'}, 'Unexpected assets')
    require(checksums(entries)==bounded(directory/'checksums.sha256',1024), 'Checksums mismatch')
    verified=unpack(entries[name],m,replay06=replay06)
    if extract is not None:
        require(extract.absolute()==extract.resolve() and (ROOT/'dist') in extract.resolve().parents
                and not extract.exists(),'Extract only to a fresh local dist directory')
        extract.mkdir(parents=True,exist_ok=False)
        for relative,content in verified.items():
            target=extract/relative
            target.parent.mkdir(parents=True,exist_ok=True)
            require(target.resolve()==target.absolute(),'Unsafe extraction path')
            with target.open('xb') as stream:
                stream.write(content)
    return m


def write(directory, entries):
    directory.mkdir(parents=True, exist_ok=True)
    require(not directory.is_symlink() and {p.name for p in directory.iterdir()} <= entries.keys(),
            'Use an empty or matching output directory')
    for name, data in entries.items():
        path = directory/name
        require(path.name==name and not path.is_symlink(), name)
        if path.exists():
            require(path.is_file() and path.stat().st_nlink==1, path)
        path.write_bytes(data)


def git(*args):
    return subprocess.check_output([executable('git','SDK revision lookup'),*args], cwd=ROOT, text=True).strip()


def validate_sources():
    for script in ('generate','development','consent'):
        subprocess.run([sys.executable,str(ROOT/'scripts'/(script+'.py')),'--check'],check=True)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path)
    parser.add_argument('--check',action='store_true',help='Build twice, compare and verify')
    parser.add_argument('--production',action='store_true')
    parser.add_argument('--verify',type=Path)
    parser.add_argument('--extract',type=Path,help='Verify then extract to a new directory under dist')
    parser.add_argument('--public-key')
    parser.add_argument('--fixture',action='store_true',help='Verify only the pinned internal fixture signer')
    args=parser.parse_args()
    if args.verify:
        require(args.public_key and not args.production,'Supply --public-key')
        print('Verified',verify(args.verify,args.public_key,args.fixture,args.extract)['version'])
        return
    require(not args.extract and not args.fixture and not args.public_key,'Verification options only')
    commit=git('rev-parse','HEAD')
    if args.production:
        require(not git('status','--porcelain') and git('rev-parse','refs/tags/v'+VERSION+'^{commit}')==commit,
                'Production requires clean tagged HEAD')
    validate_sources()
    dest=args.output or ROOT/'dist'/('release' if args.production else 'framework')/VERSION
    require(dest.absolute()==dest.resolve() and (ROOT/'dist') in dest.resolve().parents, 'Use a local dist subdirectory')
    def make():
        return assets(*build(commit,args.production),production=args.production)
    release,key=make()
    if args.check:
        require((release,key)==make(),'Reproducibility failure')
    write(dest,release)
    verify(dest,key,not args.production)
    print('Production' if args.production else 'UNTRUSTED local fixture signing',key_id(key))
    for name in sorted(release):
        print(digest(release[name]),dest/name)


if __name__=='__main__':
    main()

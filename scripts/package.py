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
COMMON = {'VERSION', 'README.md', 'compatibility/runtime.json', 'schemas/api.json',
          'lua/library/forma.lua', 'specs/api.md', 'specs/runtime.md'}
STABLE = {'lua/examples/' + name + '.lua' for name in ('hello', 'commands', 'lifecycle')}
CANDIDATE = {'examples/' + name for name in ('catalog/client/main.lua', 'catalog/package.toml',
             'shop/client/main.lua', 'shop/package.toml', 'experience/experience.toml')}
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


def check_stable_release(version, contract):
    """Allow maintenance releases without changing the supported API or runtime floor."""
    line, patch = contract.rsplit('.', 1)
    require(re.fullmatch(re.escape(line) + r'\.(0|[1-9][0-9]*)', version)
            and int(patch) <= int(version.rsplit('.', 1)[1]) < 2**64,
            f'Expected a stable {line}.x release at or above contract {contract}')


def profile(channel, version=None):
    stable = (ROOT / 'VERSION').read_text().strip()
    require(version is None or len(version) <= 96, 'Release version too long')
    if channel == 'stable':
        release = stable if version is None else version
        check_stable_release(release, stable)
        return release, stable
    if channel == 'development':
        dev = stable + '-dev.0'
        require(version in (None, dev), 'Invalid development version')
        return dev, stable
    require(channel == 'candidate' and re.fullmatch(r'0\.2\.0-rc\.[1-9][0-9]*', version or ''),
            'Expected 0.2.0-rc.N with positive N')
    return version, '0.2.0'


def from_tag(tag):
    require(tag.startswith('v'), 'Expected v tag')
    channel = 'candidate' if '-rc.' in tag else 'stable'
    return channel, profile(channel, tag[1:])[0]


def manifest_check(m):
    shape(m, read(SCHEMA))
    v, contract, channel = m['version'], m['contract_version'], m['channel']
    for core in (contract, m['compatibility']['cli'][1:]):
        require(len(core) <= 96 and all(int(x) < 2**64 for x in core.split('.')), 'Invalid SemVer')
    require(len(v) <= 96, 'Release version too long')
    if channel == 'candidate':
        require(re.fullmatch(re.escape(contract) + r'-rc\.[1-9][0-9]*', v), 'Candidate version')
    elif channel == 'stable':
        check_stable_release(v, contract)
    else:
        require(v == contract + '-dev.0', 'Version mismatch')
    require(m['source']['tag'] == ('' if channel == 'development' else 'v'+v), 'Tag mismatch')
    require(m['archive']['filename'] == 'forma-sdk-'+v+'.zip', 'Filename mismatch')
    require(m['compatibility']['runtime'] == '^'+contract, 'Runtime mismatch')


def files(channel, version, contract):
    candidate = channel == 'candidate'
    base = 'candidates/'+contract+'/'
    mapping = {'schemas/api.json':'generated/api.json', 'lua/library/forma.lua':'generated/lua/forma.lua',
               'specs/api.md':'generated/reference.md'}
    names = COMMON | (CANDIDATE if candidate else STABLE)
    result = {}
    for name in sorted(names - {'VERSION','README.md','compatibility/runtime.json'}):
        if name == 'specs/runtime.md' and candidate:
            src = 'distribution/candidate-runtime.md'
        elif candidate:
            src = base + mapping.get(name, name)
        else:
            src = name
        path = ROOT / src
        require(path.resolve() == path, 'Symlink in '+src)
        text = bounded(path, 4*MIB).decode('utf8').replace('\r\n','\n')
        if candidate and name == 'specs/api.md':
            title, marker, values = text.partition('\n## Values\n')
            require(marker and title.startswith('# Standalone '+contract+' candidate'), 'Candidate reference layout')
            text = title.splitlines()[0]+'\n\nSee [runtime rules](runtime.md).\n'+marker+values
        if name == 'specs/runtime.md' and not candidate:
            _, marker, rules = text.partition('\n\n## Resources')
            require(marker, 'Stable runtime reference layout')
            text = '# Runtime agreement '+contract+marker+rules
        require(not re.search(r'/Users/|/home/|[A-Za-z]:[/\\]Users|-----BEGIN .*PRIVATE KEY|\.\./handoffs/|proposals/v1/', text), name)
        result[name] = text.encode()
    result['VERSION'] = (contract+'\n').encode()
    status = {'stable':'Supported SDK', 'candidate':'Opt-in standalone prerelease. Native validation pending.',
              'development':'Local development only. Never distribute as trusted.'}[channel]
    result['README.md'] = (f'# Forma SDK {version}\n\n{status}\n\nLua 5.4 contract {contract}. '
        'Point LuaLS workspace.library at lua/library. Never run the editor declarations. '
        'Read [API](specs/api.md) and [runtime](specs/runtime.md). '
        + ('See examples/catalog, examples/shop and examples/experience.' if candidate else 'See lua/examples.')+'\n').encode()
    runtime = read(ROOT / 'compatibility/runtime.json') if not candidate else dict(
        version=contract, lua='5.4', environments=['standalone'])
    result['compatibility/runtime.json'] = encode(dict(runtime, channel=channel, release=version,
                                                      runtime='^'+contract))
    return result


def archive(entries):
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, 'w', allowZip64=False) as z:
        for name, data in sorted(entries.items()):
            info = zipfile.ZipInfo(name, (1980,1,1,0,0,0))
            info.create_system = 3
            info.external_attr = 0o100644 << 16
            z.writestr(info, data)
    return buf.getvalue()


def unpack(data, m):
    a = m['archive']
    require(len(data) == a['size'] <= 8*MIB and digest(data) == a['sha256'], 'Archive size or digest')
    candidate = m['channel'] == 'candidate'
    allowed = COMMON | (CANDIDATE if candidate else STABLE)
    result = {}
    with zipfile.ZipFile(io.BytesIO(data)) as z:
        require(z.namelist() == sorted(allowed), 'Unexpected ZIP paths or entries')
        for entry in z.infolist():
            limit = MIB if entry.filename == 'schemas/api.json' else 4*MIB
            require(entry.compress_type == 0 and entry.file_size == entry.compress_size
                    and 0 < entry.file_size <= limit, 'Invalid ZIP method or size')
            content = z.read(entry)
            require('\r' not in content.decode('utf8'), 'Expected UTF-8 LF')
            result[entry.filename] = content
    require(archive(result) == data, 'Noncanonical ZIP')
    version = m['contract_version']
    require(result['VERSION'] == (version+'\n').encode(), 'Invalid VERSION')
    api = parse(result['schemas/api.json'])
    require(api['version'] == version and api['lua'] == '5.4' and
            (api.get('status') == 'candidate' if candidate else 'status' not in api), 'API mismatch')
    for ns in ('Log','Commands','Resources'):
        group = api['namespaces'][ns]
        require(group and all(isinstance(f['name'],str) for f in group), 'Invalid SDK namespaces')
    require(result['lua/library/forma.lua'].startswith(b'---@meta'), 'Invalid declarations')
    require(parse(result['compatibility/runtime.json']) == dict(version=version, lua='5.4',
            environments=['standalone'] if candidate else ['shared','client'],
            release=m['version'], channel=m['channel'],runtime=m['compatibility']['runtime']), 'Runtime mismatch')
    return result


def build(channel, version, commit):
    version, contract = profile(channel, version)
    data = archive(files(channel, version, contract))
    name = 'forma-sdk-'+version+'.zip'
    m = dict(schema=1,name='forma-sdk',version=version,contract_version=contract,channel=channel,lua='5.4',
             compatibility=dict(runtime='^'+contract,cli='^0.1.0'),
             archive=dict(filename=name,size=len(data),sha256=digest(data)),
             source=dict(repository=REPO,commit=commit,tag='' if channel=='development' else 'v'+version))
    manifest_check(m)
    unpack(data,m)
    return m, data


def key_id(public):
    raw = base64.b64decode(public, validate=True)
    require(len(raw)==32 and base64.b64encode(raw).decode()==public, 'Invalid public key')
    return digest(raw)


def crypto(mode, data, *args):
    env = os.environ.copy()
    if mode != 'release':
        env.pop('SDK_SIGNING_KEY', None)
    result = subprocess.run(['node', str(ROOT/'scripts/sdk-sign.cjs'), mode, *args],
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


def verify(directory, public, fixture=False):
    if not fixture:
        require(public != (ROOT/'distribution/fixtures/public.key').read_text().strip(), 'Test key refused')
    body = bounded(directory/'manifest.json', 16384)
    side = parse(bounded(directory/'manifest.sig', 1024))
    require(type(side) is dict and set(side)=={'schema','algorithm','key_id','signature'}
            and type(side['schema']) is int and side['schema']==1 and side['algorithm']=='Ed25519'
            and side['key_id']==key_id(public) and isinstance(side['signature'],str), 'Invalid signature metadata')
    crypto('verify', body, public, side['signature'])
    m = parse(body)
    manifest_check(m)
    require(fixture or m['channel']!='development', 'Development release refused')
    name = m['archive']['filename']
    entries = {name:bounded(directory/name,8*MIB), 'manifest.json':body,
               'manifest.sig':bounded(directory/'manifest.sig',1024)}
    require({p.name for p in directory.iterdir()} == set(entries)|{'checksums.sha256'}, 'Unexpected assets')
    require(checksums(entries)==bounded(directory/'checksums.sha256',1024), 'Checksums mismatch')
    unpack(entries[name],m)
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
    return subprocess.check_output(['git',*args], cwd=ROOT, text=True).strip()


def validate_sources():
    for target in ('current','proposal-v1','candidate-0.2.0'):
        subprocess.run([sys.executable, str(ROOT/'scripts/generate.py'),'--target',target,'--check'],check=True)
    subprocess.run([sys.executable,str(ROOT/'scripts/inventory.py'),'--check'],check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--channel',choices=['stable','candidate','development'])
    parser.add_argument('--version')
    parser.add_argument('--tag')
    parser.add_argument('--output',type=Path)
    parser.add_argument('--check',action='store_true',help='Build twice and compare signed assets')
    parser.add_argument('--production',action='store_true')
    parser.add_argument('--verify',type=Path)
    parser.add_argument('--public-key',help='Pinned base64 public key')
    parser.add_argument('--fixture',action='store_true',help='Allow test key when verifying local output')
    args=parser.parse_args()
    if args.verify:
        require(args.public_key and not args.production, 'Supply --public-key')
        print('Verified',verify(args.verify,args.public_key,args.fixture)['version'])
        return
    if args.tag:
        require(not args.channel and not args.version,'Tag defines version and channel')
        channel, version = from_tag(args.tag)
    else:
        channel = args.channel or 'stable'
        version = profile(channel,args.version)[0]
    commit = git('rev-parse','HEAD')
    if args.production:
        require(args.tag and git('rev-parse','refs/tags/'+args.tag+'^{commit}')==commit
                and not git('status','--porcelain'), 'Production requires clean tagged HEAD')
    validate_sources()
    dest = args.output or ROOT/'dist'/('release' if args.production else 'local')/version
    release, public = assets(*build(channel,version,commit),production=args.production)
    if args.check:
        require((release,public)==assets(*build(channel,version,commit),production=args.production),
                'Reproducibility failure')
    write(dest,release)
    verify(dest,public,not args.production)
    print('Production' if args.production else 'UNTRUSTED fixture signing', 'key ID',key_id(public))
    for name in sorted(release):
        print(digest(release[name]),dest/name)


if __name__ == '__main__':
    main()

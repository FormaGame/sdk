"""Generate portable, deliberately untrusted installer vectors."""
import argparse
import copy
import io
import warnings
import zipfile
from pathlib import Path

import package as sdk


def generate(root):
    commit = sdk.git('rev-parse','HEAD')
    base, data = sdk.build('stable',None,commit)
    files = sdk.unpack(data,base)
    index = {}

    def emit(name, expected, manifest=base, payload=data, bad_signature=False):
        entries, pub = sdk.assets(manifest,payload)
        sdk.require(pub == (sdk.ROOT/'distribution/fixtures/public.key').read_text().strip(),'Wrong fixture key')
        if bad_signature:
            side = sdk.parse(entries['manifest.sig'])
            sig = side['signature']
            side['signature'] = ('B' if sig[0]=='A' else 'A') + sig[1:]
            entries['manifest.sig'] = sdk.encode(side)
            entries['checksums.sha256'] = sdk.checksums(entries)
        sdk.write(root/name,entries)
        index[name] = expected

    emit('stable','accept')
    emit('stable-patch','accept',*sdk.build('stable','0.1.2',commit))
    emit('candidate','opt-in',*sdk.build('candidate','0.2.0-rc.1',commit))
    emit('bad-signature','signature',bad_signature=True)
    for name, field, key, value in [
        ('bad-checksum','archive','sha256','0'*64),
        ('bad-size','archive','size',len(data)+1),
        ('runtime','compatibility','runtime','^9.0.0'),
        ('cli','compatibility','cli','^9.0.0')]:
        m=copy.deepcopy(base)
        m[field][key]=value
        emit(name,name,m)
    emit('schema','schema',dict(base,schema=2))
    for name,version in [('unsupported','9.0.0'),('version-mismatch','0.1.1')]:
        m=copy.deepcopy(base)
        m.update(version=version,contract_version=version)
        m['source']['tag']='v'+version
        m['compatibility']['runtime']='^'+version
        m['archive']['filename']='forma-sdk-'+version+'.zip'
        emit(name,name,m)

    missing=files.copy()
    del missing['lua/library/forma.lua']
    examples={'missing-file':sdk.archive(missing),
              'invalid-version':sdk.archive(dict(files,VERSION=b'garbage\n')),
              'unsafe-path':sdk.archive({**files,'../outside':b'x'}),
              'backslash':sdk.archive({**files,'..\\outside':b'x'}),
              'absolute':sdk.archive({**files,'/outside':b'x'}),
              'extra':sdk.archive({**files,'scripts/build.py':b'x'})}
    duplicate=io.BytesIO(data)
    with warnings.catch_warnings(), zipfile.ZipFile(duplicate,'a') as archive:
        warnings.simplefilter('ignore',UserWarning)
        archive.writestr(zipfile.ZipInfo('VERSION'),files['VERSION'])
    examples['duplicate']=duplicate.getvalue()
    for name, payload in examples.items():
        m=copy.deepcopy(base)
        m['archive'].update(sha256=sdk.digest(payload),size=len(payload))
        emit(name,name,m,payload)
    (root/'index.json').write_bytes(sdk.encode(index))
    (root/'public.key').write_bytes((sdk.ROOT/'distribution/fixtures/public.key').read_bytes())
    return index


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path, default=sdk.ROOT/'dist/fixtures')
    args=parser.parse_args()
    sdk.validate_sources()
    print(len(generate(args.output)), 'untrusted vectors in',args.output)

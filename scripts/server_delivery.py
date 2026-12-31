"""Read-only verifier for an approved server package or a proposed client join."""
import io
from pathlib import PurePosixPath
import stat
import zipfile

from server import CAPS, FP, ROOT, package, require, schema, toml
from contract import distinct

FIXTURE=(ROOT/'distribution/fixtures/public.key').read_text().strip()
ASSETS=set('png jpg jpeg webp ogg wav css html js woff2 uasset uexp ubulk'.split())
PRIVATE={'server','private','operator','admin','credentials','secrets','config','saved'}
MARKERS=(b'PRIVATE KEY-----',b'ghp_',b'github_pat_',b'gho_',b'forma_mock_',b'forma_pat_',b'Bearer ')


def signed(raw,sidecar,key,kind,*,fixture=False):
    require((key==FIXTURE)==fixture,'Wrong trust root')
    require(len(raw)<=4*package.MIB and len(sidecar)<=1024,'Oversize manifest')
    proof=package.parse(sidecar)
    require(set(proof)=={'schema','algorithm','key_id','signature'} and type(proof['schema']) is int
            and proof['schema']==1 and proof['algorithm']=='Ed25519' and proof['key_id']==package.key_id(key)
            and type(proof['signature']) is str,'Signature metadata')
    package.crypto('verify',raw,key,proof['signature'])
    doc=package.parse(raw)
    schema.validate(schema.SCHEMAS[kind],doc)
    require(doc['fingerprint']==FP,'version_mismatch')
    return doc


def safe(path):
    schema.validate(schema.FILE,path)
    parts=path.lower().split('/')
    require(all(not n.endswith('.') and n.split('.')[0] not in
                {'con','nul','prn','aux',*('com'+str(i) for i in range(1,10)),
                 *('lpt'+str(i) for i in range(1,10))} for n in parts),'Unsafe path')
    return parts


def files(blob,maximum,count):
    with zipfile.ZipFile(io.BytesIO(blob)) as archive:
        rows=archive.infolist()
        require(0<len(rows)<=count and sum(r.file_size for r in rows)<=maximum,'Expansion limit')
        names={r.filename.lower() for r in rows}
        require(len(names)==len(rows),'Path collision')
        result={}
        for r in rows:
            safe(r.filename)
            require(r.orig_filename==r.filename and not r.is_dir() and
                    stat.S_IFMT(r.external_attr>>16) in (0,stat.S_IFREG) and not r.flag_bits & 1 and
                    r.compress_type in (zipfile.ZIP_STORED,zipfile.ZIP_DEFLATED) and
                    not any(str(parent).lower() in names for parent in PurePosixPath(r.filename).parents),
                    'Unsafe entry')
            result[r.filename]=archive.read(r)
        return result


def artifact(doc,blob,host):
    schema.validate(schema.ARTIFACT,doc)
    require(doc['fingerprint']==FP,'version_mismatch')
    require(all(doc[k]==host[k] for k in ('platform','architecture','buildId','configuration','engine','revision')),
            'incompatible')
    req=doc['requirements']
    require(req['os']==host['os'] and set(req['dependencies'])<=set(host['dependencies'])
            and host['freeBytes']>=req['freeBytes'],'installation requirements')
    require(len(blob)==doc['bytes'] and package.digest(blob)==doc['sha256'],'checksum_mismatch')
    rows=doc['requiredFiles']
    distinct([r['path'].lower() for r in rows])
    unpacked=sum(r['bytes'] for r in rows)
    require(unpacked<=req['freeBytes'],'Insufficient staging space')
    entries=files(blob,unpacked,len(rows))
    require(set(entries)=={r['path'] for r in rows} and doc['entrypoint'] in entries,'Incomplete package')
    for row in rows:
        data=entries[row['path']]
        require(len(data)==row['bytes'] and package.digest(data)==row['sha256'],'File integrity')
    return doc['entrypoint']


def projection(row,blob):
    require(len(blob)==row['bytes'] and package.digest(blob)==row['sha256'],'checksum_mismatch')
    entries=files(blob,64*package.MIB,4096)
    require('package.toml' in entries and len(entries['package.toml'])<=262144,'Missing package manifest')
    m=toml(entries['package.toml'])
    require(not any(line.lstrip().startswith(b'#') for line in entries['package.toml'].splitlines()),'Unexpected projection comments')
    require(set(m)=={'schema','artifact_role','package','scripts','distribution','dependencies','files'}
            and type(m['schema']) is int and m['schema']==1 and m['artifact_role']=='client','Not a client split')
    p=m['package']
    require(set(p)=={'id','name','version','type','runtime','capabilities'} and p['type']=='resource'
            and p['id']==row['id'] and p['version']==row['version'] and p['runtime']=='^1.0.0'
            and set(row['grants'])<=set(p['capabilities'])<=CAPS and
            set(m['dependencies'])==set(row['dependencies']),'incompatible_package')
    require(type(p['capabilities']) is list and type(m['dependencies']) is dict and
            all(type(v) is str and v for v in m['dependencies'].values()),'Invalid metadata')
    distinct(p['capabilities'])
    selected=[]
    for group in ('scripts','distribution'):
        table=m[group]
        require(set(table)=={'client','server','shared'} and table['server']==[],'Server files')
        for role in ('client','shared'):
            for path in table[role]:
                parts=safe(path)
                require(not PRIVATE.intersection(parts) and (parts[0]==role or
                        (group=='distribution' and role=='client' and parts[0]=='ui')),'Private path')
                ext=parts[-1].split('.')[-1]
                require(ext in ({'lua'} if group=='scripts' else ASSETS),'Forbidden extension')
                selected.append(path)
    distinct(selected)
    require(blob==package.archive(entries,resource=True),'Noncanonical client split')
    require(m['files']=={'include':sorted(selected)} and set(entries)==set(selected)|{'package.toml'},
            'Unexpected content')
    require(not any(marker in data for data in entries.values() for marker in MARKERS),'Potential secret')
    return entries


def content(doc,context):
    schema.validate(schema.CONTENT,doc)
    require(doc['fingerprint']==FP,'version_mismatch')
    require(context['admitted'] is True,'not_admitted')
    require(all(doc[k]==context[k] for k in ('session','epoch','map','mapSha256','networkSha256')),
            'stale content')
    seen=set()
    for row in doc['packages']:
        require(row['id'] not in seen and set(row['dependencies'])<=seen,'dependency_failed')
        require(row['origin'] in context['origins'],'untrusted origin')
        require(set(row['grants'])<=CAPS,'Unknown grant')
        seen.add(row['id'])
    require(sum(r['bytes'] for r in doc['packages'])<=context['quota'],'quota_exceeded')


def join(doc,context,cache,downloads,effective,active_epoch):
    """Return activation order only after verifying the entire closure. No filesystem effects."""
    content(doc,context)
    staged=[]
    for row in doc['packages']:
        key=row['sha256']
        blob=cache.get(key)
        if blob is None or package.digest(blob)!=key:
            require(not context['offline'] and key in downloads,'missing_package')
            blob=downloads[key]
        projection(row,blob)
        require(row['id'] in effective and set(row['grants'])<=effective[row['id']],'permission_denied')
        staged.append(row['id'])
    require(context['admitted'] is True and active_epoch==doc['epoch'],'stale content')
    return staged


def verify_files(kind,manifest,signature,key,context,source):
    """Production read-only audit. Policy and trust must be supplied by the operator."""
    raw=package.bounded(manifest,4*package.MIB)
    doc=signed(raw,package.bounded(signature,1024),key,kind)
    if kind=='artifact':
        require(doc['bytes']<=context['maxArchiveBytes'],'Archive size')
        return artifact(doc,package.bounded(source,doc['bytes']),context)
    content(doc,context)
    require(source.is_dir() and source.resolve()==source.absolute(),'Unsafe cache')
    cache={row['sha256']:package.bounded(source/(row['sha256']+'.forma'),row['bytes'])
           for row in doc['packages']}
    return join(doc,context,cache,{}, {k:set(v) for k,v in context['effective'].items()},context['activeEpoch'])


if __name__=='__main__':
    import argparse
    from pathlib import Path
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('kind',choices=['artifact','content'])
    for flag in ('manifest','signature','context','source'):
        parser.add_argument('--'+flag,type=Path,required=True)
    parser.add_argument('--public-key',required=True)
    args=parser.parse_args()
    try:
        print(verify_files(args.kind,args.manifest,args.signature,args.public_key,
                           package.parse(package.bounded(args.context,1048576)),args.source))
    except (ValueError,KeyError,TypeError,OSError,AttributeError,RecursionError,zipfile.BadZipFile) as error:
        raise SystemExit('Rejected: '+str(error))

"""Protected tag job only. Resume matching drafts without replacing assets."""
import json
import os
import subprocess
import tempfile
from pathlib import Path
import package as sdk
from contract import require

API = 'repos/'+sdk.REPO+'/releases'


def gh(endpoint, *args, data=None):
    return subprocess.check_output(['gh','api',endpoint,*args],input=data)


def request(endpoint, method, **fields):
    return json.loads(gh(endpoint,'-X',method,'--input','-',data=sdk.encode(fields)))


def reconcile(release, tag, candidate, entries):
    require(release['tag_name']==tag and release['prerelease'] is candidate, 'Release metadata conflict')
    found = set()
    for asset in release['assets']:
        name = asset['name']
        require(name in entries and name not in found and asset['state']=='uploaded'
                and asset['size']==len(entries[name]), 'Unexpected, incomplete or conflicting asset')
        remote = gh(API+'/assets/'+str(asset['id']),'-H','Accept: application/octet-stream')
        require(remote==entries[name], 'Remote asset conflict: '+name)
        found.add(name)
    missing = sorted(set(entries)-found)
    require(release['draft'] or not missing, 'Incomplete published release')
    return missing


def upload(endpoint, name, data):
    # gh sets Content-Length from a regular file. A stdin pipe has no known
    # length and GitHub's release asset endpoint rejects chunked uploads.
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / 'asset'
        path.write_bytes(data)
        gh('https://uploads.github.com/'+endpoint+'/assets?name='+name,
           '-X','POST','-H','Content-Type: application/octet-stream','--input',str(path))


def publish(tag, entries, commit):
    channel, version = sdk.from_tag(tag)
    candidate = channel == 'candidate'
    require(set(entries)=={'forma-sdk-'+version+'.zip','manifest.json','manifest.sig','checksums.sha256'},
            'Incomplete local asset set')
    pages=json.loads(gh(API+'?per_page=100','--paginate','--slurp'))
    matches=[r for page in pages for r in page if r['tag_name']==tag]
    require(len(matches)<=1,'Multiple releases for tag')
    release = matches[0] if matches else request(API,'POST',tag_name=tag,target_commitish=commit,
                name='Forma SDK '+tag,draft=True,prerelease=candidate)
    missing=reconcile(release,tag,candidate,entries)
    if not release['draft']:
        print('Already published with identical assets')
        return
    endpoint=API+'/'+str(release['id'])
    for name in missing:
        upload(endpoint, name, entries[name])
    checked=json.loads(gh(endpoint))
    require(checked['draft'] and not reconcile(checked,tag,candidate,entries),'Incomplete draft')
    require(json.loads(gh('repos/'+sdk.REPO+'/commits/'+tag))['sha']==commit,'Tag moved')
    published=request(endpoint,'PATCH',draft=False,prerelease=candidate)
    require(not published['draft'] and published['prerelease'] is candidate,'Publish failed')


if __name__=='__main__':
    tag=os.environ['GITHUB_REF_NAME']
    require(os.environ['GITHUB_REPOSITORY']==sdk.REPO and os.environ['GITHUB_EVENT_NAME']=='push'
            and os.environ['GITHUB_REF_TYPE']=='tag','Expected upstream tag push')
    channel,version=sdk.from_tag(tag)
    directory=Path('dist/release')/version
    m=sdk.verify(directory,os.environ['SDK_SIGNING_PUBLIC_KEY'])
    commit=sdk.git('rev-parse','HEAD')
    require(m['source']['tag']==tag and m['source']['commit']==commit and m['channel']==channel,
            'Publication provenance mismatch')
    publish(tag,{p.name:p.read_bytes() for p in directory.iterdir()},commit)

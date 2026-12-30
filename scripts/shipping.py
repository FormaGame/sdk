"""Bounded process scheduling and strict devsession.py record import."""
import time
import subprocess
import json

import feedback
import integration_lock as pins
from contract import require, unique, distinct
from package import digest, bounded, parse


def budget(key):
    # Startup, operator/deadline window, inspect + change + reload, shutdown, cleanup.
    return 90 + (130 if key == 'shipping/timeout' else 125) + (
        120 if key in ('shipping/rollback','shipping/reload') else 45) + 15 + 15


def dispatch(args,meta,ids,catalog,phases,folder,env):
    shipping=meta['producer']['adapter']=='shipping'
    batches=[([k],budget(k)) for k in ids] if shipping else [(ids,min(6*3600,max(120,len(ids)*10)))]
    deadline=time.monotonic()+min(6*3600,sum(seconds for _,seconds in batches))
    rows=[]
    for keys,seconds in batches:
        request=dict(meta=meta,teardown=phases,probes=[
            {k:v for k,v in catalog[key].items() if k!='expected'} for key in keys])
        remaining=min(seconds,deadline-time.monotonic())
        require(remaining>0,'Aggregate runner deadline exceeded')
        result=subprocess.run(args,input=pins.encode(request),cwd=folder,env=env,
                              capture_output=True,timeout=remaining,check=True)
        require(time.monotonic()<=deadline,'Aggregate runner deadline exceeded')
        response=json.loads(result.stdout.decode('utf8'),object_pairs_hook=unique)
        require(pins.encode(response['meta'])==pins.encode(meta),'Adapter identity mismatch')
        batch=response['observations']
        require(sorted(item['id'] for item in batch)==sorted(keys),'Wrong adapter batch')
        rows.extend(batch)
    return rows


def files(directory,ids):
    require(directory.is_dir() and not directory.is_symlink(),'Expected a records directory')
    names={key.split('/')[1]+'.json' for key in ids}
    require({p.name for p in directory.glob('*.json')}==names,'Missing or extra Shipping records')
    return {name:bounded(directory/name,1024*1024) for name in names}


def inventory(data):
    return digest(pins.encode({k:digest(v) for k,v in data.items()}))


def read(directory,sha,ids,binary,producer):
    data=files(directory,ids)
    require(inventory(data)==sha,'Untrusted recording set')
    rows=[]
    sessions=[]
    for key in ids:
        raw=data[key.split('/')[1]+'.json']
        doc=parse(raw)
        require(set(doc)=={'program','sha256','seconds','aliveAfterDisconnect','frames'}
                and doc['program']==binary.name and doc['sha256']==producer['binarySha256']
                and doc['aliveAfterDisconnect'] is True,'Wrong Shipping process')
        seconds=doc['seconds']
        require(type(seconds) in (float,int) and 0<seconds<=budget(key)
                and (key!='shipping/timeout' or seconds>=120),'Invalid elapsed time')
        frames=doc['frames']
        require(type(frames)==list and 2<=len(frames)<=16 and feedback.exchange(frames)=='closed',
                'Incomplete recording')
        sessions.append(frames[0]['frame']['session'])
        probe=frames
        if key in ('shipping/reload','shipping/rollback'):
            require([r['frame']['method'] for r in frames[-2:]]==['session.stop','session.stopped'],
                    'Missing shutdown')
            probe=frames[:-2]
        state=feedback.exchange(probe)
        rows.append(dict(id=key,actual=dict(state=state,processExited=False),
            evidence=dict(test='Tools/devsession.py '+key,external=True,aliveAfterDisconnect=True,
                          seconds=seconds,recordSha256=digest(raw),frames=probe,shutdown=frames[len(probe):],
                          trace=[r['sender']+' '+r['frame']['method'] for r in frames])))
    distinct(sessions)
    return rows


if __name__=='__main__':
    import argparse
    from pathlib import Path
    import probes
    parser=argparse.ArgumentParser(description='Hash all seven recordings for independent review')
    parser.add_argument('directory',type=Path)
    print(inventory(files(parser.parse_args().directory,probes.GATES['06']['shipping'])))

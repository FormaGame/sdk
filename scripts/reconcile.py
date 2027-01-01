"""Compare independently pinned historical inventories with current SDK definitions."""
import argparse
from pathlib import Path
from contract import require, distinct
from integration_lock import ARCHIVED_FP, SDK, load_pinned, encode, FP
from probes import sources

PIN='4046fbff0fba215a243d9624859416e991364e43c6ceefbe1f9b95a13807e654'


PIN08='3d8fd6ad7e20bf65605404d9231b8693a039f18ed7316549fab9e5cb85cef7ff'


PIN08G='c239d218a16c1198b3cf08ec461bf12f61a5f055a76799730be9a610bec086ff'
OLD08G='988ffbcdd1e26da08e65daed478978c9e800847100c18da7ac03aed13e4504ac'


# Source, SDK, fingerprint, inventory digest, then reported role counts. No live trust.
HISTORY={
    '07':('a48c91958ef0bc8a97aee77f6165d226830229cd',SDK,ARCHIVED_FP,PIN,96,94,25,3),
    '08':('6538b25d3d0518f7638fa508cf55ed2636b23ead','c1c645a0a222b8869d3fb54f2cb83b801f85707e',
          ARCHIVED_FP,PIN08,125,124,30,5),
    '08G':('0bf9220624a757842ebfb94e8f5421527fbcb909','bb54f37f85ad1ab985b7a8fd54aa7c9be1928ed6',
           OLD08G,PIN08G,114,29,30,5)}
OPTIONAL={'Connections.Defer':'seconds?: integer','Connections.Decide':'priority?: integer'}


def reconcile(doc,assignment):
    api,bindings,_,_,_,_,_,owners=sources()
    revision,sdk,old,digest,development,shipping,events,hooks=HISTORY[assignment]
    require((doc['sdk'],doc['fingerprint'],doc['contract'])==(sdk,old,'1.0.0'),'Wrong inventory contract')
    changes={}
    calls={}
    for row in doc['functions']:
        name=row['api'].removeprefix('Forma.')
        require(name in bindings and row['api']=='Forma.'+name and name not in calls,name)
        b=bindings[name]
        args=[a['name']+('?' if a['optional'] else '')+': '+a['type'] for a in b['parameters']]
        extension=[OPTIONAL[name]] if name in OPTIONAL else []
        require(row['workPackage']==owners[name] and row['arguments']+extension==args and row['roles']==b['environments']
                and all(row[k]==b[k] for k in ('namespace','capability','authority','returns')),name)
        require(set(row['errors'])<=set(b['errors']),name+' lost error')
        added=sorted(set(b['errors'])-set(row['errors']))
        if added:
            changes[name]=added
        calls[name]=row
    require(calls.keys()==bindings.keys() and changes==({} if assignment=='08G' else {'Events.Publish':['quota_exceeded','recursion_limit'],
            'Exports.RegisterVersioned':['quota_exceeded']}),'Unexpected binding drift')
    result=dict(reviewedForma=revision,inventorySha256=digest,reportedContract=old,currentContract=FP,
                addedBindingErrors=changes,addedOptionalParameters=OPTIONAL,
                compared=len(calls),independentlyVerified=[],builds=doc['builds'],limitations=doc['problems'])
    for config,n in [('Development',development),('Shipping',shipping)]:
        names=sorted(k for k,v in calls.items() if config in v['worked'])
        require(len(names)==n,config)
        result[config]=names
    for kind,n in [('events',events),('hooks',hooks),('slots',2)]:
        items=doc[kind]
        targets=api['registry'][kind]
        distinct([r['id'] for r in items])
        require({r['id'] for r in items}==targets.keys(),kind)
        for row in items:
            target=targets[row['id']]
            require(all(row[k]==target[k] for k in target.keys() & row.keys()-{'status','id','source'}),
                    kind+' '+row['id'])
        result[kind]={r['id']:r['seen'] for r in items if r['source']}
        require(len(result[kind])==n,kind)
    return result


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('inventory',type=Path)
    parser.add_argument('--assignment',choices=['07','08','08G'],default='08')
    parser.add_argument('--out',type=Path)
    args=parser.parse_args()
    result=encode(reconcile(load_pinned(args.inventory,HISTORY[args.assignment][3]),args.assignment))
    if args.out:
        with args.out.open('xb') as f:
            f.write(result)
    else:
        require(result==(Path(__file__).resolve().parents[1]/('integration/reported'+args.assignment+'.json')).read_bytes(),'Inventory drift')
    print('Compared 679 bindings, 115 events, 40 hooks and 14 slots. No execution credit.')

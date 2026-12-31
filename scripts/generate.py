"""Generate the sole Forma Framework SDK."""
import argparse
import subprocess
from contract import build, outputs, read, require, syntax, dump
from framework import ROOT, BASE, VERSION, fingerprint, public
import scenarios


def main():
    cli=argparse.ArgumentParser()
    cli.add_argument('--check',action='store_true')
    cli.add_argument('--luac')
    args=cli.parse_args()
    if args.luac:
        from preflight import executable
        args.luac=executable(args.luac,'Lua syntax validation')
    require((ROOT/'VERSION').read_text().strip()==VERSION,'Version drift')
    files=build(BASE,read(BASE/'foundation.json'))
    outputs(BASE,files,args.check)
    from server_schema import SCHEMAS
    for name,schema in SCHEMAS.items():
        path=ROOT/'schemas/server'/(name+'.schema.json')
        if args.check:
            require(path.read_bytes()==dump(schema).encode(),'Regenerate '+name)
        else:
            path.write_bytes(dump(schema).encode())
    schemas=public()
    identity=fingerprint(schemas)
    api=schemas['api']
    cases=read(BASE/'conformance/scenarios.json')
    core=read(ROOT/'fixtures/working.json')
    calls={ns+'.'+f['name']:f for ns,fs in api['namespaces'].items() for f in fs}
    require(len(cases)==52, 'Foundation fixture count')
    scenarios.validate_cases(cases,{k:calls[k] for k in core},api['capabilities'])
    syntax(BASE,args.luac)
    syntax(ROOT/'examples',args.luac)
    syntax(ROOT/'fixtures/server',args.luac)
    syntax(ROOT/'lua',args.luac)
    if args.luac:
        scenarios.syntax(BASE,args.luac)
        for f in [*calls.values(),*schemas['properties']['properties']]:
            subprocess.run([args.luac,'-p','-'],input=f['example'].encode(),check=True)
    mirrors={'compatibility/server.json':dump(dict(framework=VERSION,fingerprint=identity,
                 management=1,profile=1,network=1,artifact=1,content=1,manifest=1,lock=1,
                 schemas=sorted(SCHEMAS),runtimeEvidenceRequired=True)),
             'schemas/api.json':files['api.json'],'lua/library/forma.lua':files['lua/forma.lua'],
             'specs/api.md':files['reference.md'].replace('../specs/runtime.md','runtime.md').replace('../handoffs/','../contract/v1/handoffs/'),
             'compatibility/runtime.json':dump(dict(version=VERSION,runtime='^1.0.0',lua='5.4',
                 environments=api['environments'],fingerprint=identity)),
             'compatibility/fingerprint.sha256':identity+'\n'}
    for name,text in mirrors.items():
        path=ROOT/name
        if args.check:
            require(path.read_bytes()==text.encode(),'Regenerate '+name)
        else:
            path.write_bytes(text.encode())
    print('Forma SDK',VERSION,identity)


if __name__=='__main__':
    main()

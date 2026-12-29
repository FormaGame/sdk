"""Local integration with a supplied Forma executable. Never launch a game or install remotely."""
import argparse
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

from contract import require

ROOT = Path(__file__).resolve().parents[1]


def check(binary, compiler):
    binary = binary.resolve(strict=True)
    work = ROOT / 'dist'
    work.mkdir(exist_ok=True)
    require(work.resolve()==work,'Unsafe scratch path')
    with tempfile.TemporaryDirectory(prefix='resources-',dir=work) as tmp:
        root = Path(tmp).resolve()
        env = dict(os.environ, FORMA_DATA_DIR=str(root/'data'), FORMA_LUAC=str(compiler.resolve(strict=True)))

        def run(*args, cwd=root):
            subprocess.run([str(binary),*args], cwd=cwd, env=env, check=True, stdout=subprocess.DEVNULL)

        run('sdk','install','--path',str(ROOT))
        run('sdk','info')
        packages=archives=0
        for folder,source in [('proposal','proposals/v1/examples'),('candidate','candidates/0.2.0/examples')]:
            copy = root/folder
            for project in sorted((ROOT/source).iterdir()):
                if not project.is_dir():
                    continue
                target = copy/project.name
                shutil.copytree(project,target,ignore=shutil.ignore_patterns('dist','.forma'))
                if not (target/'package.toml').is_file():
                    continue
                run('validate',str(target))
                run('build',str(target),'--split')
                files=sorted((target/'dist').glob('*.forma'))
                require(len(files)==3,'Expected full, client and server builds for '+project.name)
                for file in files:
                    run('inspect',str(file))
                packages+=1
                archives+=len(files)
        experience=root/'candidate/experience'
        run('install','--offline',cwd=experience)
        run('tree',cwd=experience)
        run('install','--frozen',cwd=experience)
        run('new','hello','--namespace','demo','--template','command')
        hello=root/'hello'
        run('sdk','link',cwd=hello)
        require((hello/'.forma/forma.lua').read_bytes()==(ROOT/'lua/library/forma.lua').read_bytes(),
                'Unexpected SDK projection')
        run('check',cwd=hello)
        run('build','.',cwd=hello)
        print(packages,'packages,',archives,'archives, offline and frozen installs, stable editor link passed')


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--cli',type=Path,required=True)
    parser.add_argument('--luac',type=Path,required=True)
    args=parser.parse_args()
    check(args.cli,args.luac)

"""Check SDK tool availability without installing anything."""
import argparse
import re
import shutil
import subprocess
import sys


def executable(name, operation):
    path = shutil.which(name)
    if not path:
        raise SystemExit(f'{operation} needs {name}. Install it and add it to PATH. Run scripts/preflight.py for details.')
    return path


def check(scope):
    windows = scope == 'windows'
    minimum = (3,11) if windows else (3,9)
    errors = int(sys.version_info[:2] < minimum)
    print('Python', sys.version.split()[0], 'need %d.%d+' % minimum, 'for', scope)
    tools = [('git','--version','Git 2+','source metadata',lambda v:v >= (2,)),
             ('node','--version','Node.js 18+','Ed25519 manifest signatures',lambda v:v >= (18,))]
    if scope == 'validation':
        tools.extend([('lua5.4 lua','-v','Lua 5.4','examples',lambda v:v[:2]==(5,4)),
                      ('luac5.4 luac','-v','Lua compiler 5.4','generation',lambda v:v[:2]==(5,4)),
                      ('tsc','--version','TypeScript 5.9.3','WebUI checks',lambda v:v==(5,9,3)),
                      ('ruby','--version','Ruby 2.6+','workflow tests',lambda v:v>=(2,6)),
                      ('actionlint','-version','actionlint 1+','workflow lint',lambda v:v>=(1,))])
    for names,flag,need,why,accept in tools:
        found = False
        for name in names.split():
            if not shutil.which(name):
                continue
            try:
                out = subprocess.check_output([name,flag],stderr=subprocess.STDOUT,text=True,timeout=10)
                match = re.search(r'\d+\.\d+(?:\.\d+)?',out)
                if match and accept(tuple(map(int,match.group().split('.')))):
                    print(name,match.group(),why)
                    found = True
                    break
            except (OSError,subprocess.SubprocessError):
                pass
        if not found:
            print('Missing or incompatible. Install',need,'on PATH for',why)
            errors += 1
    if windows and (sys.platform != 'win32' or sys.maxsize<=2**32):
        print('Win64 required for the Windows producer adapters')
        errors += 1
    return errors


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('scope',choices=['integration','validation','windows'],default='integration',nargs='?')
    sys.exit(bool(check(parser.parse_args().scope)))

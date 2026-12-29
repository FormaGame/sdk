"""Render reviewed source observations or compare an externally captured inventory."""
import argparse
from pathlib import Path
from contract import read, require

root = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument('--check', action='store_true')
parser.add_argument('--compare', type=Path)
args = parser.parse_args()
data = read(root / 'compatibility/native-inventory.json')
bindings = data['bindings']
api = read(root / 'schemas/api.json')
require(set(bindings) == {'Forma.'+ns+'.'+f['name'] for ns, group in api['namespaces'].items() for f in group}, 'Baseline drift')
if args.compare:
    observed = read(args.compare)
    require(observed.get('runtime') == data['runtime'] and observed.get('schema') == data['schema'], 'Baseline runtime or schema mismatch')
    actual = observed['bindings']
    diff = {k: [field for field in ('signature','returns','role','capability','binding','enforcement','accepted','errors','owner','cleanup','restriction')
                if bindings.get(k, {}).get(field) != actual.get(k, {}).get(field)]
            for k in sorted(set(actual) | set(bindings))}
    require(not any(diff.values()) and actual.keys() == bindings.keys(), diff)
path = root / 'specs/native-compatibility.md'
marker = '## Binding matrix'
lines = [path.read_text(encoding='utf8').split(marker)[0]+marker, '', data['commit']+' · '+data['evidence'], '']
for ns in api['namespaces']:
    lines += ['### '+ns,'']
    for name, row in bindings.items():
        if name.split('.')[1] != ns:
            continue
        require(row['nativeStatus']=='implemented' and not row['verification'], 'Review verification separately')
        lines += ['**'+name+'** · '+row['implementation']+'', '',row['accepted']+' → '+row['returns']+'. '+row['errors']+'. Cleanup — '+row['cleanup']+'. Tests — '+', '.join(row['automation'])+'.','']
output = '\n'.join(lines)
if args.check:
    require(path.read_bytes()==output.encode(), 'Regenerate inventory')
else:
    path.write_bytes(output.encode())

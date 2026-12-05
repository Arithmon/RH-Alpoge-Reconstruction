"""Check the saved input hashes and the axiom output of the seven compiles."""
from hashlib import sha256
import json
from pathlib import Path
import re
import sys


def prepare(audit, companion, bindings):
    for binding in bindings:
        for variant in ('submitted', 'instrumented'):
            path = audit / binding[variant]
            body = path.read_bytes()
            if sha256(body).hexdigest() != binding[variant + '_sha256']:
                raise SystemExit(f'Source hash mismatch: {path}')
            if variant == 'instrumented':
                (companion / binding['submitted']).write_bytes(body)


def check_axioms(receipts, bindings):
    allowed = {'propext', 'Classical.choice', 'Quot.sound'}
    for binding in bindings:
        module = binding['module'].split('.')[-1]
        log = (receipts / (module + '.compile.log')).read_text(encoding='utf-8')
        found = {}
        for name, axioms in re.findall(r"^'(.+)' depends on axioms: \[([^\]]*)\]", log, re.M):
            found[name] = {part.strip() for part in axioms.split(',') if part.strip()}
        for name in re.findall(r"^'(.+)' does not depend on any axioms", log, re.M):
            found[name] = set()
        for name in binding['axiom_queries']:
            if name not in found:
                raise SystemExit(f'Missing axiom output for {name}')
            unexpected = found[name] - allowed
            if unexpected:
                raise SystemExit(f'Unexpected axioms for {name}: {sorted(unexpected)}')
            print(f'{name}: {", ".join(sorted(found[name])) or "no axioms"}')


operation, audit_path, work_path = sys.argv[1:]
audit, work = Path(audit_path), Path(work_path)
bindings = json.loads((audit / 'instrumented/source-bindings.json').read_text(encoding='utf-8'))
if operation == 'sources':
    prepare(audit, work, bindings)
elif operation == 'axioms':
    check_axioms(work, bindings)
else:
    raise SystemExit(f'Unknown check: {operation}')

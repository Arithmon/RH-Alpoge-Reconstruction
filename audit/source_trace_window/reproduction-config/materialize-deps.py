#!/usr/bin/env python3
"""Materialize exact git revisions from the archive manifest; do not lake update."""
from pathlib import Path
import json, subprocess, sys
A = Path(sys.argv[1]).resolve()
m = json.loads((A / 'lake-manifest.json').read_text())
D = A / m.get('packagesDir', '.lake/packages')
D.mkdir(parents=True, exist_ok=True)
for p in m['packages']:
    assert p['type'] == 'git', p['name']
    dest = D / p['name']
    if not dest.exists():
        subprocess.run(['git', 'clone', '--no-checkout', p['url'], str(dest)], check=True)
    subprocess.run(['git', '-C', str(dest), 'checkout', '--detach', p['rev']], check=True)
    actual = subprocess.check_output(['git', '-C', str(dest), 'rev-parse', 'HEAD'], text=True).strip()
    assert actual == p['rev'], p['name']

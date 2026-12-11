#!/usr/bin/env python3
"""Fail when a load-bearing distributed config default is changed.

The Ascension client connects remotely. Some CoA defaults exist only for that client and must not be
rolled back to the upstream value: see .agents/docs/config-defaults.md.
"""

import argparse
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DEFAULT_DIST = ROOT / 'src/server/coa/conf/coa.conf.dist'

INVARIANTS = {
    'CoA.Enable': (
        '1',
        'CoA compatibility must stay enabled or the Ascension client is treated as a stock client.',
    ),
    'CoA.AllowRemoteClients': (
        '1',
        'Remote Ascension clients need it: 0 turns their extension opcodes (0x051F-0x09D3) into malformed '
        'packets and keeps the 27 s ping floor while the client pings every 5 s, so players are disconnected.',
    ),
}

# Defaults that must stay in the player-facing mode: the value must not be the convenience value.
DISABLED_INVARIANTS = {
    'CoA.UnlockAllVanity': (
        '0',
        'With 1 the server sends the whole VanityCollection.dbc as owned, so the collections UI shows every '
        'collectible, mount and companion, and every purchase is rejected as already owned.',
    ),
}


ASSIGNMENT = re.compile(r'^\s*([A-Za-z0-9_.]+)\s*=\s*(\S.*?)\s*$')


def parse(path):
    values = {}
    for line in path.read_text(encoding='utf-8').splitlines():
        if line.lstrip().startswith('#'):
            continue
        match = ASSIGNMENT.match(line)
        if match:
            values[match.group(1)] = match.group(2)
    return values


def check(path):
    findings = []
    if not path.is_file():
        return [(str(path), 'config file does not exist')]
    values = parse(path)
    for key, (required, reason) in sorted({**INVARIANTS, **DISABLED_INVARIANTS}.items()):
        if key not in values:
            findings.append((key, f'missing from {path}; must be {required}. {reason}'))
        elif values[key] != required:
            findings.append((key, f'{path} has {key} = {values[key]}, must be {required}. {reason}'))
    return findings


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('--dist', type=Path, default=DEFAULT_DIST, help='distributed config to check')
    parser.add_argument('--conf', type=Path, action='append', default=[],
                        help='effective deployed config to check as well (repeatable)')
    args = parser.parse_args(argv)

    findings = check(args.dist)
    for conf in args.conf:
        findings += check(conf)

    for key, message in findings:
        print(f'FAIL {key}: {message}')
    if findings:
        print(f'{len(findings)} config invariant(s) violated; see .agents/docs/config-defaults.md')
        return 1

    targets = ', '.join(str(p) for p in [args.dist, *args.conf])
    print(f'config defaults OK ({len(INVARIANTS) + len(DISABLED_INVARIANTS)} invariants checked: {targets})')
    return 0


if __name__ == '__main__':
    sys.exit(main())

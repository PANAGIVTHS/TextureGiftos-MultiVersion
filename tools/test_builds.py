#!/usr/bin/env python3
"""Check that versions/ holds an up-to-date ZIP for every Minecraft version."""
import sys
from zipfile import ZipFile

from build_pack import collect
from pack_config import PACK_FORMATS, ROOT


def main():
    stale = []
    for version in PACK_FORMATS:
        expected = collect(version)
        target = ROOT / 'versions' / version / f'TextureGiftos_{version}.zip'
        if not target.exists():
            stale.append(f'{version}: ZIP is missing')
            continue
        with ZipFile(target) as archive:
            actual = {name: archive.read(name) for name in archive.namelist()}
        changed = [n for n in sorted(expected.keys() | actual.keys()) if expected.get(n) != actual.get(n)]
        if changed:
            stale.append(f'{version}: {len(changed)} files differ, e.g. {changed[0]}')
    if stale:
        print('\n'.join(stale))
        print('Run: python tools/build_pack.py')
        return 1
    print(f'PASS: all {len(PACK_FORMATS)} ZIPs in versions/ are up to date.')
    return 0


if __name__ == '__main__':
    sys.exit(main())

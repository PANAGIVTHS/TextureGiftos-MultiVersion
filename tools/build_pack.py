#!/usr/bin/env python3
"""Build a resource pack for every Minecraft version. Needs only Python 3.9+.

  python tools/build_pack.py                    build every version
  python tools/build_pack.py --version 1.21.4   build one version (repeatable)
  python tools/build_pack.py --check            check everything, write nothing
  python tools/build_pack.py --weapon soulsweapons:guts_sword
                                                separate packs in custom_builds/ in
                                                which a modded item gets every model
                                                of a vanilla one (see --like)

Models, names, IDs and Minecraft versions are listed in pack.json.
Files in assets/ are never changed.
"""
from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from config import (ASSETS, ITEM_DEFINITIONS, NAME, PACK_FORMATS, RANGE_FORMAT, ROOT, at_least,
                    configured_items, is_modded, models_for)
import tenryu
from convert import convert
from definitions import generate, generate_copy
from pack_files import is_kind, read_mod_definitions, to_json
from validate import find_errors

ITEM_ID = re.compile(r'[a-z0-9_.-]+:[a-z0-9_./-]+')


def metadata(version):
    major, minor = PACK_FORMATS[version]
    pack = {'description': f'{NAME} · Minecraft Java {version}'}
    if major >= RANGE_FORMAT:
        pack.update(min_format=[major, minor], max_format=[major, minor])
    else:
        pack['pack_format'] = major
    return {'pack': pack}


def parse_weapons(values):
    """Check modded item IDs and drop repeats."""
    weapons = []
    for value in values:
        item = value.strip()
        if not ITEM_ID.fullmatch(item):
            raise ValueError(f'Invalid item ID {item!r}; expected mod:item')
        if item.startswith('minecraft:'):
            raise ValueError(f'{item} is a vanilla item; use: python tools/weapons.py assign')
        if item not in weapons:
            weapons.append(item)
    return weapons


def most_customised_item():
    """The vanilla item with the most models."""
    return max((i for i in configured_items() if not is_modded(i)), key=lambda i: len(models_for(i)), default=None)


def collect(version, weapons=(), like=None, mod_definitions=None):
    """Return the finished pack as {path: bytes}, or raise ValueError if it is broken."""
    if version not in PACK_FORMATS:
        raise ValueError(f'Unsupported Minecraft version: {version}')
    files = {'pack.mcmeta': to_json(metadata(version)),
             'pack.png': (ROOT / 'pack.png').read_bytes()}
    for file in sorted(ASSETS.rglob('*')):
        path = file.relative_to(ROOT).as_posix()
        if file.is_file() and (not is_kind(path, 'items') or at_least(version, ITEM_DEFINITIONS)):
            files[path] = file.read_bytes()
    if version == tenryu.VERSION:
        source = tenryu.FOLDER / 'resourcepack'
        files.update({f.relative_to(source).as_posix(): f.read_bytes() for f in source.rglob('*') if f.is_file()})
    files.update(generate(version))
    for item in weapons:
        files.update(generate_copy(item, like or most_customised_item(), version,
                                   (mod_definitions or {}).get(item)))
    files = convert(files, version)
    errors = find_errors(files, version, external={item.split(':')[0] for item in weapons})
    if errors:
        raise ValueError('Cannot build a broken resource pack:\n  ' + '\n  '.join(errors[:20]))
    return files


def write_zip(target, files):
    """Write a reproducible ZIP: the same input always gives the same bytes."""
    target.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(target, 'w') as archive:
        for name, data in sorted(files.items()):
            entry = ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))
            entry.create_system = 3
            entry.external_attr = 0o644 << 16
            archive.writestr(entry, data, compress_type=ZIP_DEFLATED, compresslevel=9)


def main(argv=None):
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--version', action='append', choices=PACK_FORMATS, metavar='VERSION',
                   help='Minecraft version to build; repeat for several (default: all)')
    p.add_argument('--all', action='store_true', help='build every version (the default)')
    p.add_argument('--list', action='store_true', help='list supported versions and exit')
    p.add_argument('--check', action='store_true', help='validate without writing any ZIP')
    p.add_argument('--weapon', action='append', default=[], metavar='MOD:ITEM',
                   help='modded item that should get every model of another item; repeatable')
    p.add_argument('--like', choices=[i for i in configured_items() if not is_modded(i)], metavar='ITEM',
                   help=f'item whose models --weapon copies (default: {most_customised_item()})')
    p.add_argument('--mod-file', type=Path, action='append', default=[], metavar='JAR',
                   help='the mod itself, so that weapons without a custom name keep their look')
    p.add_argument('--weapons-file', type=Path, help='text file with one MOD:ITEM per line')
    p.add_argument('--output-dir', type=Path, help='default: versions/, or custom_builds/ with --weapon')
    a = p.parse_args(argv)
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(errors='replace')  # Windows consoles cannot print every letter
    if a.list:
        for version, (major, minor) in PACK_FORMATS.items():
            print(f'{version:8} pack format {major}.{minor}')
        return 0
    try:
        lines = a.weapons_file.read_text(encoding='utf-8').splitlines() if a.weapons_file else []
        weapons = parse_weapons(a.weapon + [x for x in map(str.strip, lines) if x and not x.startswith('#')])
        if a.weapons_file and not weapons:
            raise ValueError(f'{a.weapons_file} lists no items')
        mod_definitions = read_mod_definitions(a.mod_file, weapons)
    except (OSError, ValueError) as exc:
        p.error(str(exc))
    output = a.output_dir or ROOT / ('custom_builds' if weapons else 'versions')
    prefix = f'{NAME}_Custom' if weapons else NAME
    for version in PACK_FORMATS if a.all or not a.version else a.version:
        try:
            files = collect(version, weapons, a.like, mod_definitions)
            datapack = tenryu.datapack() if version == tenryu.VERSION and not weapons else None
        except ValueError as exc:
            print(f'{version}: FAILED\n{exc}')
            return 1
        if a.check:
            print(f'{version:8} OK ({len(files)} files)')
            continue
        target = output / version / f'{prefix}_{version}.zip'
        write_zip(target, files)
        print(f'{version:8} -> {target}')
        if datapack:
            target = target.with_name(f'Tenryu_Datapack_{version}.zip')
            write_zip(target, datapack)
            print(f'{version:8} -> {target}')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())

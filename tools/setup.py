#!/usr/bin/env python3
"""Install or update TextureGiftos and its datapacks for one of your worlds.

  python tools/setup.py                          asks for everything
  python tools/setup.py PATH "My World"          PATH is your .minecraft folder
  python tools/setup.py PATH "My World" --check  only show what would be done
  python tools/setup.py PATH "My World" --addons tenryu,health_bars
                                                 only these addons (default: all)

It finds out the world's Minecraft version, copies the resource pack to resourcepacks,
turns it on, and copies the datapacks to the world. Close the game first.

PATH can also be a launcher instance or a server folder. A server gets only the datapacks:
its players need the resource pack themselves.
"""
from __future__ import annotations

import argparse
import gzip
import json
import os
import re
import shutil
import struct
import sys
from pathlib import Path

from addon import DATA_FORMATS
from build_pack import ADDONS
from config import NAME, PACK_FORMATS, ROOT


def default_folder():
    """Where the normal launcher keeps Minecraft."""
    if sys.platform == 'win32':
        return Path(os.environ.get('APPDATA', Path.home())) / '.minecraft'
    if sys.platform == 'darwin':
        return Path.home() / 'Library/Application Support/minecraft'
    return Path.home() / '.minecraft'


def read_nbt(data):
    """Minecraft's save format, as dicts and lists."""
    position = 0

    def number(code):
        nonlocal position
        value, = struct.unpack_from('>' + code, data, position)
        position += struct.calcsize(code)
        return value

    def text():
        nonlocal position
        length = number('H')
        position += length
        return data[position - length:position].decode('utf-8', 'replace')

    def value(kind):
        if kind in (1, 2, 3, 4, 5, 6):
            return number('bhiqfd'[kind - 1])
        if kind == 8:
            return text()
        if kind == 9:
            entry = number('b')
            return [value(entry) for _ in range(number('i'))]
        if kind == 10:
            found = {}
            while entry := number('b'):
                name = text()
                found[name] = value(entry)
            return found
        if kind in (7, 11, 12):
            return [number({7: 'b', 11: 'i', 12: 'q'}[kind]) for _ in range(number('i'))]
        raise ValueError(f'unknown NBT type {kind}')

    kind = number('b')
    text()
    return value(kind)


def read_world(folder):
    """(name shown in the game, Minecraft version) of a world. Either can be ''."""
    try:
        level = read_nbt(gzip.decompress((folder / 'level.dat').read_bytes()))['Data']
        return level.get('LevelName', ''), level.get('Version', {}).get('Name', '')
    except (OSError, EOFError, ValueError, KeyError, struct.error):
        return '', ''


def find_worlds(path):
    """{world folder: (name, version)}"""
    parent = path / 'saves' if (path / 'saves').is_dir() else path
    return {level.parent: read_world(level.parent) for level in sorted(parent.glob('*/level.dat'))}


def choose_world(worlds, wanted):
    """Find a world by its folder or by its name in the game."""
    wanted = wanted.strip()
    for same in (str, str.casefold):
        found = [w for w in worlds if same(w.name) == same(wanted)] or \
                [w for w, (name, _) in worlds.items() if same(name) == same(wanted)]
        if len(found) == 1:
            return found[0]
        if found:
            raise ValueError(f'Several worlds are called {wanted!r}. Use the folder name instead: '
                             + ', '.join(w.name for w in found))
    raise ValueError(f'There is no world called {wanted!r}. Found:\n{list_worlds(worlds)}')


def list_worlds(worlds):
    return '\n'.join(f'  {folder.name}' + (f'  (called {name!r})' if name and name != folder.name else '')
                     + (f'  {version}' if version else '') for folder, (name, version) in worlds.items())


def enable_pack(options, pack):
    """options.txt with this pack turned on above all others, instead of any other version of it."""
    ours = re.compile(rf'file/{re.escape(NAME)}_[\d.]+\.zip')
    lines = options.splitlines()
    for index, line in enumerate(lines):
        if line.startswith('resourcePacks:'):
            packs = json.loads(line.partition(':')[2] or '[]')
            packs = [p for p in packs if not ours.fullmatch(p)] or ['vanilla']
            lines[index] = 'resourcePacks:' + json.dumps([*packs, f'file/{pack}'], separators=(',', ':'), ensure_ascii=False)
            break
    else:
        lines.append(f'resourcePacks:["vanilla","file/{pack}"]')
    return '\n'.join(lines) + '\n'


def replace_file(target, write):
    """Write next to the file first, so that a failure never leaves half a file."""
    target.parent.mkdir(parents=True, exist_ok=True)
    temporary = target.with_name(target.name + '.tmp')
    try:
        write(temporary)
        os.replace(temporary, target)
    finally:
        temporary.unlink(missing_ok=True)


def choose_addons(wanted):
    """'all', 'none' or names separated by commas -> list of addons."""
    names = [name.strip().casefold().replace(' ', '_') for name in wanted.split(',') if name.strip()]
    known = {addon.folder.name: addon for addon in ADDONS}
    if names == ['none']:
        return []
    if not names or names == ['all']:
        return list(ADDONS)
    for name in names:
        if name not in known:
            raise ValueError(f'There is no addon called {name!r}. Choose from: {", ".join(known)}, all or none')
    if 'dragonslayer' in names:
        names.append('runes')  # they do its damage
    if 'runes' in names:
        names.append('tenryu')  # the sword they go into
    return [addon for name, addon in known.items() if name in names]


def install(path, world, version, addons=ADDONS, check=False):
    """Do the setup. Returns a list of sentences that say what was done."""
    done = []
    pack = f'{NAME}_{version}.zip'
    source = ROOT / 'versions' / version / pack
    supported = version in DATA_FORMATS
    datapacks = {addon.zip_path(version) for addon in addons if version in addon.versions}
    for file in (source, *datapacks):
        if not file.is_file():
            raise ValueError(f'{file} is missing. Download the whole project again.')

    if (path / 'server.properties').is_file():
        done.append(f'This is a server, so every player needs this resource pack: {source}')
    else:
        target = path / 'resourcepacks' / pack
        options = path / 'options.txt'
        text = enable_pack(options.read_text(encoding='utf-8'), pack) if options.is_file() else None
        if not check:
            replace_file(target, lambda file: shutil.copyfile(source, file))
            if text is not None:
                replace_file(options, lambda file: file.write_text(text, encoding='utf-8'))
        done.append(f'Resource pack: {target}')
        done.append('The resource pack is turned on in options.txt.' if text is not None else
                    'Turn the resource pack on in the game: Options > Resource Packs.')

    for addon in ADDONS if supported else ():
        datapack = addon.zip_path(version)
        target = world / 'datapacks' / datapack.name
        if datapack in datapacks:
            if not check:
                replace_file(target, lambda file: shutil.copyfile(datapack, file))
            done.append(f'{addon.title}: {target}')
            if addon.folder.name == 'mobs':
                done.append('The mobs also need the NpcsMC datapack in the same folder: https://github.com/PANAGIVTHS/NpcsMC')
        elif addon in addons and version not in addon.versions:
            done.append(f'{addon.title}: not added, needs Minecraft {addon.versions[0]} or newer')
        for old in sorted(target.parent.glob(f'{addon.file_name}_*.zip')):
            if old != target or datapack not in datapacks:
                if not check:
                    old.unlink()
                done.append(f'Removed: {old.name}')
    if not supported:
        done.append(f'No addons: they need Minecraft {next(iter(DATA_FORMATS))} or newer, and this world is {version}.')
    return done


def main(argv=None):
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('path', nargs='?', help='your .minecraft folder, launcher instance or server folder')
    p.add_argument('world', nargs='?', help='name of the world')
    p.add_argument('--version', choices=PACK_FORMATS, metavar='VERSION',
                   help='Minecraft version, if it is not the one the world was last played in')
    p.add_argument('--addons', metavar='NAMES', help='addons for this world, separated by commas: '
                   + ', '.join(addon.folder.name for addon in ADDONS) + ', all or none. Others are removed from it')
    p.add_argument('--check', action='store_true', help='show what would be done, change nothing')
    a = p.parse_args(argv)
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(errors='replace')  # Windows consoles cannot print every letter
    try:
        path = a.path or input(f'Minecraft folder [{default_folder()}]: ').strip().strip('"\'') or default_folder()
        path = Path(path).expanduser()
        if not path.is_dir():
            raise ValueError(f'This folder does not exist: {path}')
        worlds = find_worlds(path)
        if not worlds:
            raise ValueError(f'There are no worlds in {path}. Give the folder that contains "saves", or a server folder.')
        if not a.world:
            print(f'Worlds:\n{list_worlds(worlds)}')
        world = choose_world(worlds, a.world or input('World name: '))
        version = a.version or worlds[world][1]
        if version not in PACK_FORMATS:
            raise ValueError(f'This world uses Minecraft {version or "(unknown)"}, which has no pack. '
                             'If you play it in another version, add for example: --version 1.21.11')
        addons = a.addons
        if addons is None and not a.world and version in DATA_FORMATS:
            addons = input(f'Addons ({", ".join(addon.folder.name for addon in ADDONS)}) [all]: ')
        done = install(path, world, version, choose_addons(addons or 'all'), a.check)
    except PermissionError as exc:
        print(f'Could not change {exc.filename}. Close Minecraft or the server and try again.', file=sys.stderr)
        return 1
    except (OSError, ValueError) as exc:
        print(exc, file=sys.stderr)
        return 1
    except (EOFError, KeyboardInterrupt):
        print('\nStopped. Nothing was changed.', file=sys.stderr)
        return 1
    print(f'{"Would set up" if a.check else "Set up"} "{world.name}" for Minecraft {version}:')
    print('\n'.join(f'  {line}' for line in done))
    if not a.check:
        print('Done. Start the game and open the world.')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())

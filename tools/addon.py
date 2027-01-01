"""An addon: a datapack, and art that build_pack.py adds to the normal resource pack.

Each folder in addons/ has datapack/, resourcepack/, settings.json and the finished versions/.
"""
from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

from pack_files import to_json, write_zip

# Minecraft version -> datapack format (pack_version in version.json of the client jar).
# 1.21.9 is the first version with every ingredient for Tenryū's Shriek: it added the
# oxidized lightning rod.
DATA_FORMATS = {
    '1.21.9': (88, 0), '1.21.10': (88, 0), '1.21.11': (94, 1), '26.1': (101, 1), '26.1.1': (101, 1),
    '26.1.2': (101, 1), '26.2': (107, 1), '26.3': (121, 0), '26.4': (129, 0), '26.4.1': (129, 0),
}

NEW_LOOT_KEYS = '26.3'  # loot tables, item modifiers and predicates renamed some keys


def rename_loot_keys(value):
    names = {'function': 'type', 'condition': 'type', 'functions': 'modifier'}
    if isinstance(value, list):
        return [rename_loot_keys(entry) for entry in value]
    if isinstance(value, dict) and value.get('function') == 'minecraft:sequence':
        del names['functions']
    # Several conditions became one. Under the old name the game ignores them: then a rare drop comes every time
    if isinstance(value, dict) and isinstance(value.get('conditions'), list):
        value = dict(value)
        several = value.pop('conditions')
        value['condition'] = several[0] if len(several) == 1 else {'condition': 'minecraft:all_of', 'terms': several}
        names = {key: name for key, name in names.items() if key != 'condition'}
        return {names.get(key, key): entry if key == 'components' else rename_loot_keys(entry) for key, entry in value.items()}
    if isinstance(value, dict):  # components keep their names
        return {names.get(key, key): entry if key == 'components' else rename_loot_keys(entry)
                for key, entry in value.items()}
    return value


class Addon:
    versions = tuple(DATA_FORMATS)  # Minecraft versions it is for

    def __init__(self, folder, file_name, title):
        self.folder, self.file_name, self.title = folder, file_name, title

    def zip_path(self, version):
        return self.folder / 'versions' / version / f'{self.file_name}_{version}.zip'

    def looks(self, version):
        """Files for the normal resource pack."""
        if version not in DATA_FORMATS:
            return {}
        source = self.folder / 'resourcepack'
        return {file.relative_to(source).as_posix(): file.read_bytes()
                for file in source.rglob('*') if file.is_file()}

    def datapack(self, version, words):
        """The datapack as {path: bytes}, with each $WORD replaced by its value in `words`."""
        data_format = list(DATA_FORMATS[version])
        files = {'pack.mcmeta': to_json({'pack': {
            'description': f'{self.title} · Minecraft Java {version}',
            'min_format': data_format, 'max_format': data_format}})}
        source = self.folder / 'datapack'
        for file in sorted(source.rglob('*')):
            if file.is_file():
                content = file.read_text(encoding='utf-8')
                unknown = {w for w in re.findall(r'\$[A-Z_]+', content) if w not in words}
                if unknown:
                    raise ValueError(f'{file} uses unknown words: {unknown}')
                content = re.sub(r'\$[A-Z_]+', lambda m: str(words[m[0]]), content)
                files[file.relative_to(source).as_posix()] = content.encode('utf-8')
        return files


def run(doc, addon, datapack, argv=None):
    """The command line of an addon's tool."""
    p = argparse.ArgumentParser(description=doc, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--version', action='append', choices=addon.versions, metavar='VERSION',
                   help='Minecraft version to build; repeat for several (default: all)')
    p.add_argument('--check', action='store_true', help='check without writing any ZIP')
    p.add_argument('--output-dir', type=Path, help=f'default: addons/{addon.folder.name}/versions/')
    a = p.parse_args(argv)
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(errors='replace')  # Windows consoles cannot print every letter
    for version in a.version or addon.versions:
        try:
            files = datapack(version)
        except ValueError as exc:
            print(f'{version}: FAILED\n{exc}')
            return 1
        if a.check:
            print(f'{version:8} OK ({len(files)} files)')
            continue
        target = addon.zip_path(version)
        if a.output_dir:
            target = a.output_dir / version / target.name
        write_zip(target, files)
        print(f'{version:8} -> {target}')
    return 0

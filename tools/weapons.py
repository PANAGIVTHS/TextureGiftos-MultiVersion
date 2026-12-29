#!/usr/bin/env python3
"""Add models and choose which weapons use them. Updates pack.json for you.

  python tools/weapons.py list
  python tools/weapons.py add my_sword.json --name "My Sword" --item netherite_sword
  python tools/weapons.py assign guts --item diamond_axe
  python tools/weapons.py assign guts --item soulsweapons:guts_sword --mod-file mod.jar
  python tools/weapons.py unassign guts --item diamond_axe
  python tools/weapons.py remove my_sword

Every change is checked against all Minecraft versions first. If something is
wrong, nothing is changed. Otherwise the packs in versions/ are rebuilt.
"""
from __future__ import annotations

import argparse
import difflib
import json
import re
import subprocess
import sys
from pathlib import Path

from config import EMISSIVE, NAMESPACE, ROOT, VANILLA_ITEMS, is_modded
from pack_files import read_mod_definitions, texture_ref

PACK_JSON = ROOT / 'pack.json'
MODEL_DIR = ROOT / f'assets/{NAMESPACE}/models/item'
TEXTURE_DIR = ROOT / f'assets/{NAMESPACE}/textures/item'
TEXTURE_PREFIX = f'{NAMESPACE}:item/'
# Files that belong to a texture: its animation and its glow.
COMPANIONS = ('.png.mcmeta', f'{EMISSIVE}.png', f'{EMISSIVE}.png.mcmeta')
ITEM_ID = re.compile(r'[a-z0-9_.-]+:[a-z0-9_./-]+')


class Problem(Exception):
    """A mistake to explain to the user."""


class Changes:
    """File changes that can be undone if the packs no longer build."""

    def __init__(self):
        self.before = {}

    def _remember(self, path):
        self.before.setdefault(path, path.read_bytes() if path.exists() else None)

    def write(self, path, data):
        self._remember(path)
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)

    def delete(self, path):
        if path.exists():
            self._remember(path)
            path.unlink()

    def undo(self):
        for path, data in self.before.items():
            if data is None:
                path.unlink(missing_ok=True)
            else:
                path.write_bytes(data)


def dump_config(config):
    """Format pack.json compactly, with one short line per setting."""
    def line(value):
        return json.dumps(value, ensure_ascii=False)
    versions = [f'{line(k)}: {line(v)}' for k, v in config['versions'].items()]
    rows = [', '.join(versions[i:i + 6]) for i in range(0, len(versions), 6)]
    models = ['    {\n' + ',\n'.join(f'      {line(k)}: {line(v)}' for k, v in model.items()) + '\n    }'
              for model in config['models']]
    head = ''.join(f'  {line(k)}: {line(v)},\n' for k, v in config.items() if k not in ('versions', 'models'))
    return ('{\n' + head + '  "versions": {\n    ' + ',\n    '.join(rows) + '\n  },\n  "models": [\n'
            + ',\n'.join(models) + '\n  ]\n}\n').encode('utf-8')


def parse_item(text):
    """Accept netherite_sword, minecraft:netherite_sword, "Netherite Sword" or mod:item."""
    item = text.strip().lower().replace(' ', '_').removeprefix('minecraft:')
    if ':' in item:
        if not ITEM_ID.fullmatch(item):
            raise Problem(f'{text!r} is not a valid item ID. Modded items look like soulsweapons:guts_sword.')
        return item
    if item not in VANILLA_ITEMS:
        close = difflib.get_close_matches(item, VANILLA_ITEMS, 3)
        hint = f' Did you mean {", ".join(close)}?' if close else ' Modded items need their mod ID: mod:item.'
        raise Problem(f'Unknown or unsupported item {text!r}.{hint}')
    return item


def find_model(config, text):
    """Find a model by path (swords/guts), short name (guts) or in-game name."""
    wanted = text.strip().lower()
    found = [m for m in config['models']
             if wanted in (m['model'], m['model'].split('/')[-1], *(n.lower() for n in m['names']))]
    if len(found) == 1:
        return found[0]
    names = ', '.join(m['model'] for m in found or config['models'])
    raise Problem(f'{text!r} matches several models: {names}' if found
                  else f'No model called {text!r}. Available: {names}')


def pick_id(config, model, item, requested=None):
    """Reuse the ID the model has on another item, else take the next free one."""
    taken = {m['items'][item]: m['model'] for m in config['models'] if item in m['items']}
    if requested is not None:
        if not 0 < requested < 2 ** 24:  # floats cannot tell larger IDs apart
            raise Problem('IDs must be between 1 and 16777215.')
        if requested in taken:
            raise Problem(f'ID {requested} on {item} already shows {taken[requested]}.')
        return requested
    for code in model['items'].values():
        if code not in taken:
            return code
    folder = model['model'].split('/')[0]
    every = {code for m in config['models'] for code in m['items'].values()}
    same = {code for m in config['models'] if m['model'].split('/')[0] == folder for code in m['items'].values()}
    code = max(same or every or {123000}) + 1
    while code in every:
        code += 1
    return code


def assign(config, model, items, requested=None):
    for item in items:
        if item in model['items']:
            raise Problem(f'{model["model"]} is already on {item} with ID {model["items"][item]}.')
        model['items'][item] = pick_id(config, model, item, requested)


def update_mod_definitions(config, jars, items):
    """Save the mods' own item definitions, and forget those of unused items."""
    modded = [item for item in items if is_modded(item)]
    if jars and not modded:
        raise Problem('--mod-file is only for modded items, such as soulsweapons:guts_sword.')
    try:
        saved = dict(config.get('mod_definitions', {}))
        if jars:
            saved = {item: doc for item, doc in saved.items() if item not in modded}
            saved.update(read_mod_definitions(jars, modded))
    except ValueError as exc:
        raise Problem(str(exc)) from None
    used = {item for model in config['models'] for item in model['items']}
    config['mod_definitions'] = {item: doc for item, doc in saved.items() if item in used}
    if not config['mod_definitions']:
        del config['mod_definitions']
    if modded and not jars:
        print('Tip: add --mod-file MOD.jar so that weapons without a custom name keep their look on 1.21.4+.')


def default_folder(config, item):
    """Where the item's other models are, else its last word: diamond_axe -> axes."""
    for model in config['models']:
        if item in model['items']:
            return model['model'].split('/')[0]
    return re.sub('[^a-z0-9]', '_', item.split(':')[-1]).split('_')[-1] + 's'


def find_texture(ref, source, folders):
    """Look for a texture's PNG next to the model, by path and then by name."""
    relative = ref.split(':')[-1]
    for folder in folders:
        for candidate in (folder / f'{relative}.png', folder / f'{Path(relative).name}.png',
                          folder / 'textures' / f'{relative}.png',
                          folder / 'textures' / f'{Path(relative).name}.png'):
            if candidate.is_file():
                return candidate
    # Exported straight into another resource pack: assets/<ns>/models/... -> textures/...
    for parent in source.parents:
        if parent.name == 'models' and (parent.parent / 'textures' / f'{relative}.png').is_file():
            return parent.parent / 'textures' / f'{relative}.png'
    return None


def import_model(changes, source, path, texture_folders):
    """Copy a Blockbench Java model and its textures into assets/."""
    if source.suffix == '.bbmodel':
        raise Problem('That is a Blockbench project. In Blockbench use File > Export > Export Block/Item Model '
                      'and give this script the exported .json.')
    try:
        doc = json.loads(source.read_text(encoding='utf-8-sig'))
    except OSError as exc:
        raise Problem(f'Cannot read {source}: {exc.strerror}') from None
    except ValueError:
        raise Problem(f'{source} is not valid JSON.') from None
    if not isinstance(doc, dict) or not (doc.get('elements') or doc.get('parent')) or 'minecraft:geometry' in doc:
        raise Problem(f'{source} is not a Java Block/Item model. Convert it in Blockbench with '
                      'File > Convert Project, then export it.')
    folder, name = path.rsplit('/', 1)
    for key, value in (doc.get('textures') or {}).items():
        ref = texture_ref(value)
        if not isinstance(ref, str) or ref.startswith('#'):
            continue
        image = find_texture(ref, source, texture_folders)
        if image is None:
            space, _, relative = ref.rpartition(':')
            if space not in ('', 'minecraft'):
                if (ROOT / f'assets/{space}/textures/{relative}.png').exists():
                    continue
            elif relative.startswith(('block/', 'item/')):
                print(f'  texture {key}: {ref} (assumed to be a vanilla texture)')
                continue
            raise Problem(f'Cannot find the texture {ref}. Put {Path(relative).name}.png next to the model, '
                          'or give its folder with --textures.')
        filename = re.sub(r'[^a-z0-9_.-]', '_', image.stem.lower())
        target = TEXTURE_DIR / folder / f'{filename}.png'
        if target.exists() and target.read_bytes() != image.read_bytes():
            target = target.with_name(f'{name}_{filename}.png')
            if target.exists() and target.read_bytes() != image.read_bytes():
                raise Problem(f'A different texture is already saved as {target.relative_to(ROOT)}.')
        if not target.exists():
            changes.write(target, image.read_bytes())
            for suffix in COMPANIONS:
                extra = image.with_name(image.stem + suffix)
                if extra.is_file():
                    changes.write(target.with_name(target.stem + suffix), extra.read_bytes())
        ref = f'{TEXTURE_PREFIX}{folder}/{target.stem}'
        doc['textures'][key] = {**value, 'sprite': ref} if isinstance(value, dict) else ref
        print(f'  texture {key}: {target.relative_to(ROOT).as_posix()}')
    changes.write(MODEL_DIR / f'{path}.json', (json.dumps(doc, ensure_ascii=False, indent='\t') + '\n').encode('utf-8'))


def model_textures(path):
    refs = map(texture_ref, json.loads(path.read_text(encoding='utf-8')).get('textures', {}).values())
    return {ref for ref in refs if isinstance(ref, str) and ref.startswith(TEXTURE_PREFIX)}


def remove_model(changes, config, model):
    """Delete a model, plus the textures that no other model uses."""
    path = MODEL_DIR / f'{model["model"]}.json'
    config['models'].remove(model)
    if path.exists():
        unused = model_textures(path)
        for other in MODEL_DIR.rglob('*.json'):
            if other != path:
                unused -= model_textures(other)
        changes.delete(path)
        for ref in unused:
            image = TEXTURE_DIR / f'{ref.removeprefix(TEXTURE_PREFIX)}.png'
            for suffix in ('.png', *COMPANIONS):
                changes.delete(image.with_name(image.stem + suffix))
    changes.delete(ROOT / f'assets/{NAMESPACE}/items/{model["model"]}.json')


def show(models):
    for model in models:
        print(f'{model["model"]}  (names: {", ".join(model["names"])})')
        for item, code in model['items'].items():
            print(f'  {item:28} CustomModelData {code}')


def run_build(*args):
    return subprocess.run([sys.executable, str(ROOT / 'tools/build_pack.py'), *args], capture_output=True, text=True,
                          encoding='utf-8', errors='replace')


def main(argv=None):
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = p.add_subparsers(dest='command', required=True, metavar='COMMAND')
    commands.add_parser('list', help='show every model, its names and IDs')
    add = commands.add_parser('add', help='import a Blockbench model')
    add.add_argument('file', type=Path, help='exported Java Block/Item model (.json)')
    add.add_argument('--name', action='append', required=True, help='in-game name; repeat for alternatives')
    add.add_argument('--folder', help='folder for the model files, e.g. swords (default: from the item)')
    add.add_argument('--textures', type=Path, action='append', default=[], help='folder with the PNGs')
    for name, text in (('assign', 'show a model on another item'), ('unassign', 'stop showing a model on an item')):
        commands.add_parser(name, help=text).add_argument('model', help='for example guts')
    commands.add_parser('remove', help='delete a model').add_argument('model')
    for name in ('add', 'assign', 'unassign'):
        commands.choices[name].add_argument('--item', action='append', required=True,
                                            help='netherite_sword or mod:item; repeatable')
    for name in ('add', 'assign'):
        commands.choices[name].add_argument('--id', type=int, help='CustomModelData ID (default: chosen for you)')
        commands.choices[name].add_argument('--mod-file', type=Path, action='append', default=[], metavar='JAR',
                                            help='for modded items: the mod itself, to keep its normal look')
    for name in ('add', 'assign', 'unassign', 'remove'):
        commands.choices[name].add_argument('--no-build', action='store_true', help='do not rebuild versions/')
    a = p.parse_args(argv)
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(errors='replace')  # Windows consoles cannot print every letter

    config = json.loads(PACK_JSON.read_text(encoding='utf-8'))
    if a.command == 'list':
        show(config['models'])
        return 0
    changes = Changes()
    try:
        items = list(dict.fromkeys(parse_item(item) for item in getattr(a, 'item', [])))
        if a.command == 'add':
            stem = re.sub(r'[^a-z0-9_]+', '_', a.file.stem.lower()).strip('_')
            folder = a.folder or default_folder(config, items[0])
            if not stem or not re.fullmatch(r'[a-z0-9_-]+', folder):
                raise Problem('Model and folder names may only use a-z, 0-9 and _.')
            names = [name.strip() for name in a.name]
            if not all(names):
                raise Problem('The name cannot be empty.')
            model = {'model': f'{folder}/{stem}', 'names': names, 'items': {}}
            if (MODEL_DIR / f'{model["model"]}.json').exists():
                raise Problem(f'{model["model"]} already exists. Rename the file, or use "remove" first.')
            config['models'].append(model)
            assign(config, model, items, a.id)
            import_model(changes, a.file.resolve(), model['model'],
                         [t.resolve() for t in a.textures] + [a.file.resolve().parent])
        else:
            model = find_model(config, a.model)
            if a.command == 'assign':
                assign(config, model, items, a.id)
            elif a.command == 'remove':
                remove_model(changes, config, model)
            else:
                for item in items:
                    if item not in model['items']:
                        raise Problem(f'{model["model"]} is not on {item}.')
                    del model['items'][item]
                if not model['items']:
                    raise Problem(f'That is the last item using {model["model"]}. '
                                  f'To delete the model: python tools/weapons.py remove {a.model}')
        update_mod_definitions(config, getattr(a, 'mod_file', []), items if a.command in ('add', 'assign') else [])
        changes.write(PACK_JSON, dump_config(config))
        checked = run_build('--check')
        if checked.returncode:
            raise Problem((checked.stdout + checked.stderr).strip().split('FAILED\n')[-1])
    except Problem as exc:
        changes.undo()
        print(f'Nothing was changed.\n{exc}', file=sys.stderr)
        return 1
    except BaseException:
        changes.undo()
        raise
    print('Removed:' if a.command == 'remove' else 'Done:')
    show([model])
    if a.no_build:
        print('Now run: python tools/build_pack.py')
        return 0
    built = run_build()
    if built.returncode:
        print(f'Saved, but building failed:\n{built.stdout}{built.stderr}', file=sys.stderr)
        return 1
    print('Rebuilt every pack in versions/.')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())

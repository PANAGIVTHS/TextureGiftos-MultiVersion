#!/usr/bin/env python3
"""Validate generated pack structure/references for one or every Java release.

This is a structural check, not a substitute for loading the pack in-game.
"""
from __future__ import annotations

import argparse
import json
import struct
import sys
from pathlib import Path
from zipfile import ZipFile

from model_textures import model_issues
from pack_config import (ITEM_DEFINITIONS, MODELS, OVERSIZED_GUI, PACK_FORMATS, SPLIT_ATLASES,
                         at_least, configured_items, exists_in, is_modded, modded_namespaces,
                         vanilla_file)


def target(ref, kind):
    ns, sep, rel = ref.partition(':')
    if not sep:
        ns, rel = 'minecraft', ns
    return f'assets/{ns}/{kind}/{rel}.json' if kind == 'models' else f'assets/{ns}/{kind}/{rel}.png'


def geometry_problems(doc, version):
    """Model shapes this Minecraft version refuses to load."""
    textures = [t.get('sprite') if isinstance(t, dict) else t for t in doc.get('textures', {}).values()]
    folders = {t.split(':')[-1].split('/')[0] for t in textures if isinstance(t, str) and not t.startswith('#')}
    if at_least(version, SPLIT_ATLASES) and {'block', 'item'} <= folders:
        yield 'mixes block/ and item/ textures'
    for index, element in enumerate(doc.get('elements', [])):
        if any(not -16 <= value <= 32 for value in element.get('from', []) + element.get('to', [])):
            yield f'element {index} extends outside -16..32'
        rotation = element.get('rotation') or {}
        if at_least(version, '1.21.11'):
            continue
        angle = rotation.get('angle', 0)
        if 'axis' not in rotation and rotation:
            yield f'element {index} uses multi-axis rotation, which needs 1.21.11+'
        elif abs(angle) > 45 or (not at_least(version, '1.21.6') and angle % 22.5):
            yield f'element {index} rotation of {angle} degrees is not allowed'


def inspect(files, version, warnings=None, external=()):
    """Return a list of errors. Models in `external` namespaces come from mods."""
    errors = []
    def err(msg):
        errors.append(f'{version}: {msg}')
    if 'pack.mcmeta' not in files or 'pack.png' not in files:
        err('Missing pack.mcmeta or pack.png at the ZIP root')
        return errors
    try:
        meta = json.loads(files['pack.mcmeta'])['pack']
        major, minor = PACK_FORMATS[version]
        if major >= 69:
            if meta.get('min_format') != [major, minor] or meta.get('max_format') != [major, minor]:
                err(f'Wrong resource-pack format range, expected {major}.{minor}')
        elif meta.get('pack_format') != major:
            err(f'Wrong resource-pack format, expected {major}')
    except (ValueError, KeyError, TypeError) as e:
        err(f'Bad pack.mcmeta: {e}')
    modern = at_least(version, ITEM_DEFINITIONS)
    models = {}
    for file, data in files.items():
        if not file.startswith('assets/'):
            if file not in ('pack.mcmeta', 'pack.png'):
                err(f'Unexpected root file {file}')
            continue
        if file.endswith('.json'):
            try:
                doc = json.loads(data)
            except (ValueError, UnicodeDecodeError) as e:
                err(f'Invalid JSON {file}: {e}')
                continue
            if '/models/' in file:
                models[file] = doc
                for problem in geometry_problems(doc, version):
                    err(f'{file}: {problem}')
                parent = doc.get('parent')
                if parent and target(parent, 'models') not in files and not target(parent, 'models').startswith('assets/minecraft/'):
                    err(f'{file}: nonexistent custom parent {parent}')
                for node in doc.get('overrides', []):
                    ref = node.get('model')
                    if ref and target(ref, 'models') not in files and not target(ref, 'models').startswith('assets/minecraft/'):
                        err(f'{file}: absent override model {ref}')
            if '/items/' in file:
                if not modern:
                    err(f'Old Minecraft version must not contain item definitions: {file}')
                def walk(v):
                    if isinstance(v, dict):
                        if v.get('type') == 'minecraft:model':
                            ref = v.get('model')
                            if not isinstance(ref, str):
                                err(f'{file}: missing model reference')
                            elif target(ref, 'models') not in files and ref.partition(':')[0] not in {'minecraft', *external, *modded_namespaces()}:
                                err(f'{file}: missing referenced model {ref}')
                        for sub in v.values():
                            walk(sub)
                    elif isinstance(v, list):
                        for sub in v:
                            walk(sub)
                walk(doc)
                if at_least(version, OVERSIZED_GUI) and 'oversized_in_gui' not in doc:
                    err(f'{file}: large inventory icons would be cut off (oversized_in_gui)')
        if file.endswith('.png'):
            if len(data) < 24 or data[:8] != b'\x89PNG\r\n\x1a\n':
                err(f'Invalid PNG header: {file}')
                continue
            w, h = struct.unpack('>II', data[16:24])
            if w <= 0 or h <= 0:
                err(f'Invalid PNG dimensions: {file}')
            elif not at_least(version, SPLIT_ATLASES) and (w % 16 or h % 16):
                # One odd-sized sprite disables mipmaps for every block in the game.
                err(f'{file} is {w}x{h}; both sides must be multiples of 16')
            meta_file = file + '.mcmeta'
            if meta_file in files:
                try:
                    anim = json.loads(files[meta_file])['animation']
                    fw, fh = anim.get('width', w), anim.get('height', w)
                    if not (isinstance(fw, int) and isinstance(fh, int) and fw > 0 and fh > 0 and w % fw == 0 and h % fh == 0):
                        err(f'Invalid animation frame size: {file} ({w}x{h})')
                    else:
                        count = w // fw * h // fh
                        for frame in anim.get('frames', []):
                            n = frame.get('index', -1) if isinstance(frame, dict) else frame
                            if not isinstance(n, int) or not (0 <= n < count):
                                err(f'Animation frame out of range: {file} = {n}')
                except (ValueError, KeyError, TypeError) as e:
                    err(f'Malformed animation {meta_file}: {e}')
        if file.endswith('.properties'):
            raw = data.decode('utf8')
            if not raw.isascii():
                err(f'{file}: .properties files must be ASCII')
            lines = dict(line.split('=', 1) for line in raw.splitlines() if '=' in line)
            model = lines.get('model')
            if model and target(model, 'models') not in files:
                err(f'{file}: referenced CIT model does not exist: {model}')
    for level, name, detail in model_issues(files):
        if level == 'ERROR':
            err(f'{name}: {detail}')
        elif warnings is not None:
            warnings.append(f'{version}: {name}: {detail}')
    for model in MODELS:
        if f'assets/mcd/models/item/{model["model"]}.json' not in files:
            err(f'pack.json lists {model["model"]}, but assets/mcd/models/item/{model["model"]}.json is missing')
    for item in configured_items():
        if is_modded(item) or not exists_in(item, version):
            continue
        if modern or vanilla_file(item, 'models', version):
            folder = 'items' if modern else 'models/item'
            if f'assets/minecraft/{folder}/{item}.json' not in files:
                err(f'No model selector for {item}')
    return errors


def main():
    from build_pack import collect  # build_pack imports this module
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--version', choices=PACK_FORMATS, help='Validate one supported Java release')
    p.add_argument('--zip', type=Path, help='Validate a built pack ZIP (requires --version)')
    a = p.parse_args()
    if a.zip and not a.version:
        p.error('--zip requires --version')
    errors = []
    all_warnings = []
    for version in (a.version,) if a.version else PACK_FORMATS:
        if a.zip:
            with ZipFile(a.zip) as z:
                files = {name: z.read(name) for name in z.namelist() if not name.endswith('/')}
        else:
            files = collect(version)
        warnings = []
        e = inspect(files, version, warnings)
        errors.extend(e)
        all_warnings.extend(warnings)
        print(f'{version:8s} {"FAIL" if e else "OK"}  ({len(files)} pack files, {len(e)} errors, {len(warnings)} warnings)')
    for e in errors:
        print('ERROR:', e)
    for warning in all_warnings:
        print('WARN:', warning)
    print(f'{len(errors)} total errors; {len(all_warnings)} warnings.')
    return int(bool(errors))


if __name__ == '__main__':
    sys.exit(main())

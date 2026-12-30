"""Find mistakes that Minecraft would reject or show as broken models."""
from __future__ import annotations

import json
import struct

from config import (FREE_ROTATION, ITEM_DEFINITIONS, MODELS, NAMESPACE, PACK_FORMATS, RANGE_FORMAT,
                    SMOOTH_ROTATION, SPLIT_ATLASES, at_least, modded_namespaces)
from pack_files import (asset_path, faces, inherited_textures, is_kind, resolve_texture, split_ref,
                        texture_ref)


def references(node, key='model'):
    """Every model name in an item definition or list of overrides."""
    if isinstance(node, dict):
        if isinstance(node.get(key), str):
            yield node[key]
        node = node.values()
    if not isinstance(node, str) and hasattr(node, '__iter__'):
        for child in node:
            yield from references(child, key)


def is_missing(ref, kind, files, external=()):
    """Vanilla files are not in the pack, so only other namespaces can be checked."""
    return split_ref(ref)[0] not in {'minecraft', *external} and asset_path(ref, kind) not in files


def check_model(doc, files, version):
    textures, may_have_more = inherited_textures(doc, files)
    for ref in [doc.get('parent'), *references(doc.get('overrides', []))]:
        if ref and is_missing(ref, 'models', files):
            yield f'model {ref} does not exist'
    for key in textures:
        ref = resolve_texture(f'#{key}', textures)
        if ref is None:
            if not may_have_more:
                yield f'texture {key} is not defined'
        elif is_missing(ref, 'textures', files):
            yield f'texture {ref} does not exist'
    for index, direction, face in faces(doc):
        if resolve_texture(face.get('texture'), textures) is None and not may_have_more:
            yield f'element {index} has no texture on its {direction} face'
    folders = {split_ref(texture_ref(value))[1].split('/')[0] for value in textures.values()}
    if at_least(version, SPLIT_ATLASES) and {'block', 'item'} <= folders:
        yield 'mixes block/ and item/ textures'
    for index, element in enumerate(doc.get('elements', [])):
        if any(not -16 <= value <= 32 for value in element['from'] + element['to']):
            yield f'element {index} extends outside -16..32'
        rotation = element.get('rotation')
        if not rotation or at_least(version, FREE_ROTATION):
            continue
        angle = rotation.get('angle', 0)
        if 'axis' not in rotation:
            yield f'element {index} rotates around several axes, which needs {FREE_ROTATION}+'
        elif abs(angle) > 45 or (angle % 22.5 and not at_least(version, SMOOTH_ROTATION)):
            yield f'element {index} rotation of {angle} degrees is not allowed'


def check_texture(path, files, version):
    data = files[path]
    if data[:8] != b'\x89PNG\r\n\x1a\n' or len(data) < 24:
        yield 'is not a PNG image'
        return
    width, height = struct.unpack('>II', data[16:24])
    in_block_atlas = path.split('/')[2:4] in (['textures', 'block'], ['textures', 'item'])
    if in_block_atlas and not at_least(version, SPLIT_ATLASES) and (width % 16 or height % 16):
        # One odd-sized texture turns off mipmaps for every block in the game.
        yield f'is {width}x{height}; both sides must be multiples of 16'
    if path + '.mcmeta' not in files:
        return
    animation = json.loads(files[path + '.mcmeta']).get('animation', {})
    frame_width, frame_height = animation.get('width', width), animation.get('height', width)
    if width % frame_width or height % frame_height:
        yield f'is {width}x{height}, which does not divide into {frame_width}x{frame_height} animation frames'
        return
    count = (width // frame_width) * (height // frame_height)
    for frame in animation.get('frames', []):
        index = frame['index'] if isinstance(frame, dict) else frame
        if not 0 <= index < count:
            yield f'animation uses frame {index}, but only 0-{count - 1} exist'


def check_file(path, files, version, external):
    if path.endswith('.png'):
        yield from check_texture(path, files, version)
    elif path.startswith('assets/minecraft/optifine/cit/') and path.endswith('.properties'):
        rule = dict(line.split('=', 1) for line in files[path].decode('ascii').splitlines())
        if asset_path(rule['model'], 'models') not in files:
            yield f'model {rule["model"]} does not exist'
    elif path.endswith(('.json', '.mcmeta')):
        doc = json.loads(files[path])
        if is_kind(path, 'models'):
            yield from check_model(doc, files, version)
        elif is_kind(path, 'items'):
            if not at_least(version, ITEM_DEFINITIONS):
                yield f'item definitions need {ITEM_DEFINITIONS}+'
            for ref in references(doc):
                if is_missing(ref, 'models', files, external):
                    yield f'model {ref} does not exist'


def find_errors(files, version, external=(), required=MODELS):
    """Return a list of problems. Models in `external` namespaces come from mods.
    `required` are the models from pack.json that must be there."""
    errors = []
    external = {*external, *modded_namespaces()}
    major, minor = PACK_FORMATS[version]
    pack = json.loads(files['pack.mcmeta'])['pack']
    declared = pack.get('min_format') if major >= RANGE_FORMAT else [pack.get('pack_format'), minor]
    if declared != [major, minor]:
        errors.append(f'pack.mcmeta: expected pack format {major}.{minor}')
    for model in required:
        path = f'assets/{NAMESPACE}/models/item/{model["model"]}.json'
        if path not in files:
            errors.append(f'pack.json lists {model["model"]}, but {path} does not exist')
    for path in sorted(files):
        try:
            errors += [f'{path}: {problem}' for problem in check_file(path, files, version, external)]
        except (ValueError, KeyError, TypeError, AttributeError) as exc:
            errors.append(f'{path}: malformed file ({type(exc).__name__}: {exc})')
    return errors

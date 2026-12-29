"""Adapt the models to one Minecraft version.

Works on copies in memory; files in assets/ are never changed. Anything that
cannot be converted without changing how the model looks raises ValueError.
"""
from __future__ import annotations

import json

from config import (EMISSIVE, ITEM_DEFINITIONS, LIGHT_EMISSION, NAMESPACE, OBJECT_TEXTURES,
                    OVERSIZED_GUI, SHADE_DIRECTION, SLUG, SPLIT_ATLASES, at_least)
from pack_files import (asset_path, faces, inherited_textures, is_kind, resolve_texture, split_ref,
                        texture_ref, to_json)


def convert_shade(doc, version):
    """26.3 replaced "shade": false with "shade_direction_override": "up"."""
    for index, element in enumerate(doc.get('elements', [])):
        if at_least(version, SHADE_DIRECTION):
            if element.pop('shade', True) is False:
                element['shade_direction_override'] = 'up'
        elif 'shade_direction_override' in element:
            direction = element.pop('shade_direction_override')
            if direction != 'up':
                raise ValueError(f'element {index}: shade_direction_override {direction!r} needs {SHADE_DIRECTION}+')
            element['shade'] = False


def convert_texture_objects(doc, version):
    """Before 26.1 a texture can only be a plain string."""
    if at_least(version, OBJECT_TEXTURES):
        return
    for key, value in doc.get('textures', {}).items():
        if isinstance(value, dict):
            if value.get('force_translucent'):
                raise ValueError(f'texture {key}: force_translucent needs {OBJECT_TEXTURES}+')
            doc['textures'][key] = value['sprite']


def clamp_uvs(doc):
    """UVs outside 0-16 show slivers of whichever texture is next in the atlas."""
    for _, _, face in faces(doc):
        if any(not 0 <= value <= 16 for value in face.get('uv', [])):
            face['uv'] = [min(max(value, 0), 16) for value in face['uv']]


def drop_missing_parent(doc, files):
    """Blockbench can leave a parent that is not in the pack. Models with their
    own shape do not need it."""
    parent = doc.get('parent')
    if parent and doc.get('elements') and split_ref(parent)[0] != 'minecraft' \
            and asset_path(parent, 'models') not in files:
        del doc['parent']


def drop_untextured_faces(doc, files):
    """Faces using an undefined texture variable would show as purple squares."""
    textures, may_have_more = inherited_textures(doc, files)
    if may_have_more:
        return
    for index, direction, face in list(faces(doc)):
        if resolve_texture(face.get('texture'), textures) is None:
            del doc['elements'][index]['faces'][direction]


def copy_parent_shape(doc, files):
    """Give a model that only swaps its parent's textures its own copy of the shape,
    because its textures can glow in other places."""
    shape = doc
    while doc.get('textures') and not shape.get('elements') and shape.get('parent'):
        path = asset_path(shape['parent'], 'models')
        if path not in files:
            return
        shape = json.loads(files[path])
    if shape is not doc and shape.get('elements'):
        doc['elements'] = shape['elements']


def add_glow(doc, files):
    """Draw the glow texture (blade_e.png for blade.png) over each face at full
    brightness. Older versions need OptiFine or Continuity for this."""
    textures, _ = inherited_textures(doc, files)
    overlays = []
    for element in doc.get('elements', []):
        glowing = {}
        for direction, face in element.get('faces', {}).items():
            ref = resolve_texture(face.get('texture'), textures)
            if ref and asset_path(ref + EMISSIVE, 'textures') in files:
                key = face['texture'].lstrip('#') + EMISSIVE
                while textures.get(key, ref + EMISSIVE) != ref + EMISSIVE:
                    key += '_'
                textures[key] = doc.setdefault('textures', {})[key] = ref + EMISSIVE
                glowing[direction] = {**face, 'texture': f'#{key}'}
        if glowing:
            overlays.append({**element, 'faces': glowing, 'light_emission': 15})
    if overlays:
        doc['elements'] += overlays


def use_one_atlas(doc, files):
    """Since 1.21.11 a model cannot mix block/ and item/ textures. If it does,
    copy its item textures, with their animation and glow, into the block folder."""
    textures = doc.get('textures', {})
    refs = {key: split_ref(texture_ref(value)) for key, value in textures.items()
            if not texture_ref(value).startswith('#')}
    if not any(path.startswith('block/') for _, path in refs.values()):
        return
    for key, (namespace, path) in refs.items():
        if not path.startswith('item/'):
            continue
        source = f'assets/{namespace}/textures/{path}.png'
        if source not in files:
            raise ValueError(f'mixes block/ textures with {namespace}:{path}, which is not in this pack')
        copy = f'{namespace}:block/{SLUG}_compat/{path}'
        for suffix in ('.png', '.png.mcmeta', f'{EMISSIVE}.png', f'{EMISSIVE}.png.mcmeta'):
            original = f'assets/{namespace}/textures/{path}{suffix}'
            if original in files:
                files[asset_path(copy, 'textures').removesuffix('.png') + suffix] = files[original]
        textures[key] = {**textures[key], 'sprite': copy} if isinstance(textures[key], dict) else copy


def convert(files, version):
    """Return a copy of the pack that works on this version."""
    out = dict(files)
    for path in [p for p in sorted(files) if is_kind(p, 'models')]:
        doc = json.loads(files[path])
        try:
            if at_least(version, LIGHT_EMISSION):
                copy_parent_shape(doc, files)
            convert_shade(doc, version)
            convert_texture_objects(doc, version)
            clamp_uvs(doc)
            drop_missing_parent(doc, files)
            drop_untextured_faces(doc, files)
            if at_least(version, LIGHT_EMISSION):
                add_glow(doc, files)
            if at_least(version, SPLIT_ATLASES):
                use_one_atlas(doc, out)
        except ValueError as exc:
            raise ValueError(f'{path}: {exc}') from None
        if doc != json.loads(files[path]):
            out[path] = to_json(doc)
    if at_least(version, ITEM_DEFINITIONS):
        # Lets item_model="<namespace>:swords/x" show a model on any item.
        prefix = f'assets/{NAMESPACE}/models/item/'
        for path in [p for p in files if p.startswith(prefix) and p.endswith('.json')]:
            name = path[len(prefix):-len('.json')]
            out.setdefault(f'assets/{NAMESPACE}/items/{name}.json', to_json(
                {'model': {'type': 'minecraft:model', 'model': f'{NAMESPACE}:item/{name}'}}))
    if at_least(version, OVERSIZED_GUI):
        # Otherwise icons larger than a slot are cut off at its edge.
        for path in [p for p in out if is_kind(p, 'items')]:
            doc = json.loads(out[path])
            if 'oversized_in_gui' not in doc:
                out[path] = to_json({**doc, 'oversized_in_gui': True})
    return out

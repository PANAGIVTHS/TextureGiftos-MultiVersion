"""Helpers for a resource pack held in memory as {path: bytes}."""
from __future__ import annotations

import json


def to_json(doc):
    return (json.dumps(doc, ensure_ascii=False, indent=2) + '\n').encode('utf-8')


def split_ref(ref):
    """'mcd:item/x' -> ('mcd', 'item/x'). No namespace means minecraft."""
    namespace, colon, path = ref.partition(':')
    return (namespace, path) if colon else ('minecraft', ref)


def asset_path(ref, kind):
    """File that a 'models' or 'textures' reference points to."""
    namespace, path = split_ref(ref)
    return f'assets/{namespace}/{kind}/{path}.{"png" if kind == "textures" else "json"}'


def is_kind(path, kind):
    """True for JSON files in assets/<namespace>/<kind>/, where kind is 'models' or 'items'."""
    parts = path.split('/')
    return parts[0] == 'assets' and len(parts) > 3 and parts[2] == kind and path.endswith('.json')


def texture_ref(value):
    """Textures are 'ref', or {'sprite': 'ref', ...} since 26.1."""
    return value.get('sprite') if isinstance(value, dict) else value


def faces(doc):
    """Every (element index, direction, face) of a model."""
    for index, element in enumerate(doc.get('elements', [])):
        for direction, face in element.get('faces', {}).items():
            yield index, direction, face


def inherited_textures(doc, files):
    """Return (texture variables including parents', whether a vanilla parent may add more)."""
    textures, seen = dict(doc.get('textures', {})), set()
    while doc.get('parent') and doc['parent'] not in seen:
        seen.add(doc['parent'])
        path = asset_path(doc['parent'], 'models')
        if path not in files:
            return textures, path.startswith('assets/minecraft/')
        doc = json.loads(files[path])
        textures = {**doc.get('textures', {}), **textures}
    return textures, False


def resolve_texture(ref, textures):
    """Follow '#variable' links to a real texture, or return None."""
    seen = set()
    while isinstance(ref, str) and ref.startswith('#'):
        if ref in seen:
            return None
        seen.add(ref)
        ref = texture_ref(textures.get(ref[1:]))
    return ref

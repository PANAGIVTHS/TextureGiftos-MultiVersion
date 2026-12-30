"""Helpers for a resource pack held in memory as {path: bytes}."""
from __future__ import annotations

import json
from zipfile import ZIP_DEFLATED, BadZipFile, ZipFile, ZipInfo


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


def read_mod_definitions(jars, items):
    """Find the mods' own definitions of these items: {item: definition}.

    Our definition replaces the mod's, so it has to contain what the mod shows for
    an item that is not renamed. Mods without a definition (before 1.21.4) are fine.
    """
    found, known = {}, set()
    for jar in jars:
        try:
            with ZipFile(jar) as archive:
                names = set(archive.namelist())
                known |= {item for item in items if names & {asset_path(item, 'items'), _item_model(item)}}
                found.update({item: json.loads(archive.read(asset_path(item, 'items')))
                              for item in items if asset_path(item, 'items') in names})
        except (OSError, BadZipFile) as exc:
            raise ValueError(f'Cannot read {jar}: {exc}') from None
    missing = [item for item in items if item not in known]
    if jars and missing:
        raise ValueError(f'The mod file does not contain {", ".join(missing)}. Check the item ID.')
    return found


def _item_model(item):
    namespace, name = split_ref(item)
    return f'assets/{namespace}/models/item/{name}.json'


def write_zip(target, files):
    """Write a reproducible ZIP: the same input always gives the same bytes."""
    target.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(target, 'w') as archive:
        for name, data in sorted(files.items()):
            entry = ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))
            entry.create_system = 3
            entry.external_attr = 0o644 << 16
            archive.writestr(entry, data, compress_type=ZIP_DEFLATED, compresslevel=9)

"""Load pack.json (versions, models, names, IDs) and compare Minecraft versions."""
from __future__ import annotations

import json
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ASSETS = ROOT / 'assets'
CONFIG = json.loads((ROOT / 'pack.json').read_text(encoding='utf-8'))

# Minecraft version -> (major, minor) resource-pack format.
PACK_FORMATS = {
    version: tuple(fmt) if isinstance(fmt, list) else (fmt, 0)
    for version, fmt in CONFIG['versions'].items()
}
MODELS = CONFIG['models']
# Vanilla's own item files, copied from the Mojang client jars.
VANILLA_ITEMS = json.loads((ROOT / 'tools/vanilla_items.json').read_text(encoding='utf-8'))

# First version with each behaviour. Read out of the Mojang client jars.
COMPONENTS = '1.20.5'        # item NBT replaced by data components
ITEM_DEFINITIONS = '1.21.4'  # assets/<ns>/items/*.json replaces model overrides
NAME_SELECT = '1.21.5'       # minecraft:select can read the custom_name component
OVERSIZED_GUI = '1.21.6'     # GUI icons are clipped unless oversized_in_gui is set
SPLIT_ATLASES = '1.21.11'    # block and item textures live in separate atlases


def at_least(version, release):
    """True if version >= release (26.x sorts after every 1.x)."""
    return _key(version) >= _key(release)


def _key(version):
    return tuple(int(part) for part in version.split('.'))


def models_for(item):
    """[(model path, CustomModelData ID, names)] for one item, by ID."""
    found = [(m['model'], m['items'][item], m['names']) for m in MODELS if item in m['items']]
    codes = [code for _, code, _ in found]
    if len(set(codes)) != len(codes):
        raise ValueError(f'pack.json: duplicate CustomModelData ID for {item}')
    return sorted(found, key=lambda entry: entry[1])


def configured_items():
    return list(dict.fromkeys(item for m in MODELS for item in m['items']))


def is_modded(item):
    return ':' in item


def modded_namespaces():
    return {item.split(':')[0] for item in configured_items() if is_modded(item)}


def exists_in(item, version):
    """False for vanilla items this version does not have yet, like maces in 1.20.1."""
    if is_modded(item):
        return True
    if item not in VANILLA_ITEMS:
        raise ValueError(f'pack.json: unknown or unsupported item {item!r}')
    return at_least(version, VANILLA_ITEMS[item]['since'])


def vanilla_file(item, kind, version):
    """Vanilla's 'models' or 'definitions' entry for a version, or None."""
    entries = VANILLA_ITEMS[item].get(kind, {})
    found = [entry for since, entry in entries.items() if at_least(version, since)]
    return found[-1] if found else None


def _plain(text):
    """Drop accents: ū -> u."""
    return ''.join(c for c in unicodedata.normalize('NFD', text) if not unicodedata.combining(c))


def name_variants(name):
    """Spellings a player may type. Vanilla only supports exact name matches."""
    variants = []
    for accents in (name, _plain(name)):
        for quote in ("'", '’'):
            spelled = accents.replace("'", quote).replace('’', quote)
            variants += [spelled, spelled.lower()]
    return list(dict.fromkeys(variants))


def cit_pattern(name):
    """Case-insensitive CIT pattern. '?' stands in for apostrophes and accented
    letters, which players type differently and .properties files can garble."""
    chars = (c if c.isascii() and c != "'" else '?' for c in unicodedata.normalize('NFC', name))
    return f'ipattern:*{"".join(chars)}*'

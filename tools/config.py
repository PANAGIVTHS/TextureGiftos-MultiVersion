"""Settings from pack.json, vanilla item data and Minecraft version facts."""
from __future__ import annotations

import json
import re
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ASSETS = ROOT / 'assets'
CONFIG = json.loads((ROOT / 'pack.json').read_text(encoding='utf-8'))

NAME = CONFIG['name']            # used in file names and descriptions
NAMESPACE = CONFIG['namespace']  # assets/<namespace>/ holds our models and textures
SLUG = re.sub('[^a-z0-9]+', '_', NAME.lower())
MODELS = CONFIG['models']
MOD_DEFINITIONS = CONFIG.get('mod_definitions', {})  # mods' own item definitions, saved by --mod-file

# Minecraft version -> (major, minor) resource-pack format.
PACK_FORMATS = {
    version: tuple(fmt) if isinstance(fmt, list) else (fmt, 0)
    for version, fmt in CONFIG['versions'].items()
}
# Vanilla's own item files, copied from the Mojang client jars.
VANILLA_ITEMS = json.loads((ROOT / 'tools/vanilla_items.json').read_text(encoding='utf-8'))

EMISSIVE = '_e'  # suffix of glow textures, as set in assets/minecraft/optifine/emissive.properties

# First version with each behaviour. Read out of the Mojang client jars.
COMPONENTS = '1.20.5'        # item NBT replaced by data components
LIGHT_EMISSION = '1.21.2'    # model elements can glow by themselves
ITEM_DEFINITIONS = '1.21.4'  # assets/<ns>/items/*.json replaces model overrides
NAME_SELECT = '1.21.5'       # minecraft:select can read the custom_name component
OVERSIZED_GUI = '1.21.6'     # GUI icons are clipped unless oversized_in_gui is set
SMOOTH_ROTATION = '1.21.6'   # any angle up to 45 degrees, not just steps of 22.5
SPLIT_ATLASES = '1.21.11'    # a model cannot mix block and item textures
FREE_ROTATION = '1.21.11'    # any angle around any axes
OBJECT_TEXTURES = '26.1'     # textures can be {"sprite": ...}
SHADE_DIRECTION = '26.3'     # "shade" replaced by "shade_direction_override"
RANGE_FORMAT = 69            # pack format that introduced min_format/max_format


def at_least(version, release):
    """True if version >= release (26.x sorts after every 1.x)."""
    return _key(version) >= _key(release)


def _key(version):
    return tuple(int(part) for part in version.split('.'))


def path_for(model, version):
    """The file a model uses. One that needs a newer version (`since`) has an older one to take its place (`before`)."""
    return model['before'] if 'since' in model and not at_least(version, model['since']) else model['model']


def frames_of(model):
    """The files that show a bow while it is drawn, from the first moment to the last."""
    return [f'{model["model"]}_pulling_{number}' for number in range(model.get('pulling', 0))]


def too_new(version):
    """Model files that this version cannot load."""
    return {path for m in MODELS if 'since' in m and not at_least(version, m['since'])
            for path in [m['model'], *frames_of(m)]}


def models_for(item, version=None):
    """[(model path, CustomModelData ID, names)] for one item, by ID."""
    found = [(path_for(m, version) if version else m['model'], m['items'][item], m['names']) for m in MODELS if item in m['items']]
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


def _cit_text(name, wildcard):
    """The name in plain ASCII, as .properties files need. Apostrophes and accents match
    any character, because players type them differently. Other scripts are escaped."""
    text = ''
    for c in unicodedata.normalize('NFC', name):
        if c in "'’" or (not c.isascii() and _plain(c).isascii()):
            text += wildcard
        elif not c.isascii():
            text += c.encode('utf-16-be').hex(' ', 2).replace(' ', '\\u').join(('\\u', ''))
        else:
            text += c
    return text


def cit_pattern(name):
    """Match names that contain this one, in any case."""
    return f'ipattern:*{_cit_text(name, "?")}*'


def cit_pattern_except_exact(name, handled):
    """Like cit_pattern, but leave the exact spellings of all `handled` names to the game.
    CIT mods cut off large inventory icons since 1.21.6; the game does not."""
    def regex(text):
        return _cit_text(''.join(c if c.isalnum() or c in " '’" else '.' for c in text), '.')
    exact = '|'.join(dict.fromkeys(regex(text) for n in handled for text in (n, n.lower())))
    return f'iregex:(?-i:(?!(?:{exact})$)).*{regex(name)}.*'

"""Generate the files that tell Minecraft when to show each custom model."""
from __future__ import annotations

import json

from pack_config import (ASSETS, COMPONENTS, ITEM_DEFINITIONS, MODELS, NAME_SELECT, ROOT,
                         at_least, cit_pattern, configured_items, exists_in, is_modded,
                         models_for, name_variants, vanilla_file)

CIT = 'assets/minecraft/optifine/cit/texturegiftos'


def pretty_json(obj):
    return (json.dumps(obj, ensure_ascii=False, indent=2) + '\n').encode('utf-8')


def model_node(ref):
    return {'type': 'minecraft:model', 'model': ref}


# --- 1.21.4 and newer: item definitions ------------------------------------

def vanilla_definition(item, version):
    """What the game shows for this item when nothing custom matches."""
    if is_modded(item):
        namespace, name = item.split(':', 1)
        return {'model': model_node(f'{namespace}:item/{name}')}
    return vanilla_file(item, 'definitions', version) or {'model': model_node(f'minecraft:item/{item}')}


def item_definition(item, models, version):
    """Pick by CustomModelData, then by name (1.21.5+), then show the original."""
    original = vanilla_definition(item, version)
    fallback = original['model']
    if at_least(version, NAME_SELECT):
        cases, owner = [], {}
        for path, _, names in models:
            spellings = []
            for spelling in (s for name in names for s in name_variants(name)):
                if owner.setdefault(spelling, path) != path:
                    raise ValueError(f'pack.json: name {spelling!r} is used by {owner[spelling]} and {path}')
                if spelling not in spellings:
                    spellings.append(spelling)
            cases.append({'when': spellings, 'model': model_node(f'mcd:item/{path}')})
        fallback = {
            'type': 'minecraft:select', 'property': 'minecraft:component',
            'component': 'minecraft:custom_name', 'cases': cases, 'fallback': fallback,
        }
    # Thresholds mean ">= ID", so the last entry hands higher IDs back.
    entries = [{'threshold': code, 'model': model_node(f'mcd:item/{path}')} for path, code, _ in models]
    entries.append({'threshold': models[-1][1] + 1, 'model': fallback})
    return {**original, 'model': {
        'type': 'minecraft:range_dispatch', 'property': 'minecraft:custom_model_data',
        'entries': entries, 'fallback': fallback,
    }}


# --- 1.21.3 and older: model overrides -------------------------------------

def legacy_model(item, version):
    """The vanilla model plus our IDs, or None if this item only works through CIT."""
    vanilla = vanilla_file(item, 'models', version)
    if vanilla is None:
        return None
    if isinstance(vanilla, str):  # shorthand for "this parent, with the item's own texture"
        vanilla = {'parent': f'minecraft:item/{vanilla}', 'textures': {'layer0': f'minecraft:item/{item}'}}
    states = vanilla.get('overrides', [])
    models = models_for(item)
    # The last match wins and IDs mean "this or higher", so our models come after
    # vanilla's states (such as a drawn bow), and higher IDs restore vanilla.
    overrides = states + [{'predicate': {'custom_model_data': code}, 'model': f'mcd:item/{path}'}
                          for path, code, _ in models]
    after = {'custom_model_data': models[-1][1] + 1}
    for state in [{'predicate': {}, 'model': f'minecraft:item/{item}'}] + states:
        overrides.append({'predicate': {**after, **state['predicate']}, 'model': state['model']})
    return {**vanilla, 'overrides': overrides}


# --- OptiFine / CIT Resewn rules, for renaming on every version -------------

def cit_rule(item, path, condition):
    return f'type=item\nitems={item}\nmodel=item/custom/{path}\n{condition}\n'.encode('ascii')


def cit_name(name, version):
    key = r'components.minecraft\:custom_name' if at_least(version, COMPONENTS) else 'nbt.display.Name'
    return f'{key}={cit_pattern(name)}'


def cit_id(code, version):
    key = r'components.minecraft\:custom_model_data' if at_least(version, COMPONENTS) else 'nbt.CustomModelData'
    return f'{key}={code}'


def cit_files(version):
    out = {}
    # CIT can only load models from the minecraft namespace, so wrap ours.
    for source in sorted((ASSETS / 'mcd/models/item').rglob('*.json')):
        path = source.relative_to(ASSETS / 'mcd/models/item').with_suffix('').as_posix()
        out[f'assets/minecraft/models/item/custom/{path}.json'] = pretty_json({'parent': f'mcd:item/{path}'})
    for model in MODELS:
        path = model['model']
        items = [item if is_modded(item) else f'minecraft:{item}'
                 for item in model['items'] if exists_in(item, version)]
        items += [item for item in model.get('cit_items', []) if item not in items]
        for index, name in enumerate(model['names'] if items else []):
            out[f'{CIT}/{path.replace("/", "_")}_{index}.properties'] = cit_rule(
                ' '.join(items), path, cit_name(name, version))
    return out


def cit_id_files(item, models, version):
    """Rules that select by CustomModelData, for items without a vanilla model."""
    label = item.replace(':', '_').replace('/', '_')
    return {f'{CIT}/id_{label}_{code}.properties': cit_rule(item, path, cit_id(code, version))
            for path, code, _ in models}


# --- Entry points -----------------------------------------------------------

def definition_file(item, models, version):
    namespace, _, name = (item if is_modded(item) else f'minecraft:{item}').partition(':')
    path = f'assets/{namespace}/items/{name}.json'
    if (ROOT / path).exists():
        raise ValueError(f'{path} already exists; delete it, the build generates this file')
    return {path: pretty_json(item_definition(item, models, version))}


def generate(version):
    files = cit_files(version)
    for item in configured_items():
        if not exists_in(item, version):
            continue
        models = models_for(item)
        if at_least(version, ITEM_DEFINITIONS):
            files.update(definition_file(item, models, version))
            continue
        model = None if is_modded(item) else legacy_model(item, version)
        if model:
            files[f'assets/minecraft/models/item/{item}.json'] = pretty_json(model)
        else:
            files.update(cit_id_files(item if is_modded(item) else f'minecraft:{item}', models, version))
    return files


def generate_modded(item, version):
    """Give a modded item every Netherite Sword model (the --weapon option)."""
    swords = models_for('netherite_sword')
    label = item.replace(':', '_').replace('/', '_')
    files = {}
    for path, _, names in swords:
        for index, name in enumerate(names):
            files[f'{CIT}/extra_{label}_{path.replace("/", "_")}_{index}.properties'] = cit_rule(
                item, path, cit_name(name, version))
    files.update(definition_file(item, swords, version) if at_least(version, ITEM_DEFINITIONS)
                 else cit_id_files(item, swords, version))
    return files

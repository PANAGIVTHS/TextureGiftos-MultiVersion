"""Generate the files that tell Minecraft when to show each custom model."""
from __future__ import annotations

from config import (ASSETS, COMPONENTS, ITEM_DEFINITIONS, MODELS, MOD_DEFINITIONS, NAME_SELECT,
                    NAMESPACE, ROOT, SLUG, at_least, cit_pattern, cit_pattern_except_exact, configured_items,
                    exists_in, frames_of, is_modded, models_for, name_variants, path_for, too_new, vanilla_file)
from pack_files import to_json

CIT = f'assets/minecraft/optifine/cit/{SLUG}'


def model_node(ref):
    return {'type': 'minecraft:model', 'model': ref}


def look_node(path):
    """A model of ours. A bow that has them shows its own models while it is drawn."""
    rest = model_node(f'{NAMESPACE}:item/{path}')
    frames = next((frames_of(m) for m in MODELS if m['model'] == path), [])
    if not frames:
        return rest
    first, *others = [model_node(f'{NAMESPACE}:item/{frame}') for frame in frames]
    # A bow is fully drawn after 20 ticks
    return {'type': 'minecraft:condition', 'property': 'minecraft:using_item', 'on_false': rest, 'on_true': {
        'type': 'minecraft:range_dispatch', 'property': 'minecraft:use_duration', 'scale': 0.05, 'fallback': first,
        'entries': [{'threshold': round(number / len(others), 3), 'model': node} for number, node in enumerate(others, 1)]}}


# --- 1.21.4 and newer: item definitions ------------------------------------

def original_definition(item, version):
    """What the game shows for this item when nothing custom matches."""
    if is_modded(item):
        namespace, name = item.split(':', 1)
        return MOD_DEFINITIONS.get(item) or {'model': model_node(f'{namespace}:item/{name}')}
    return vanilla_file(item, 'definitions', version) or {'model': model_node(f'minecraft:item/{item}')}


def item_definition(item, models, version, original=None):
    """Pick by CustomModelData, then by name (1.21.5+), then show the original."""
    original = original or original_definition(item, version)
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
            cases.append({'when': spellings, 'model': look_node(path)})
        fallback = {
            'type': 'minecraft:select', 'property': 'minecraft:component',
            'component': 'minecraft:custom_name', 'cases': cases, 'fallback': fallback,
        }
    # Thresholds mean ">= ID", so the last entry hands higher IDs back.
    entries = [{'threshold': code, 'model': look_node(path)} for path, code, _ in models]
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
    models = models_for(item, version)
    # The last match wins and IDs mean "this or higher", so our models come after
    # vanilla's states (such as a drawn bow), and higher IDs restore vanilla.
    overrides = states + [{'predicate': {'custom_model_data': code}, 'model': f'{NAMESPACE}:item/{path}'}
                          for path, code, _ in models]
    after = {'custom_model_data': models[-1][1] + 1}
    for state in [{'predicate': {}, 'model': f'minecraft:item/{item}'}] + states:
        overrides.append({'predicate': {**after, **state['predicate']}, 'model': state['model']})
    return {**vanilla, 'overrides': overrides}


# --- OptiFine / CIT Resewn rules, for renaming on every version -------------

def cit_rule(item, path, condition):
    return f'type=item\nitems={item}\nmodel=item/custom/{path}\n{condition}\n'.encode('ascii')


def cit_name(name, version, handled=()):
    """Match an item name. `handled` are the names the item's own definition matches."""
    key = r'components.minecraft\:custom_name' if at_least(version, COMPONENTS) else 'nbt.display.Name'
    pattern = cit_pattern_except_exact(name, handled) if handled and at_least(version, NAME_SELECT) else cit_pattern(name)
    # The longest name wins, so "Dragon Sword" is not taken for "Sword".
    return f'weight={len(name)}\n{key}={pattern}'


def cit_id(code, version):
    key = r'components.minecraft\:custom_model_data' if at_least(version, COMPONENTS) else 'nbt.CustomModelData'
    return f'{key}={code}'


def cit_files(version):
    out = {}
    # CIT can only load models from the minecraft namespace, so wrap ours.
    folder = ASSETS / NAMESPACE / 'models/item'
    for source in sorted(folder.rglob('*.json')):
        path = source.relative_to(folder).with_suffix('').as_posix()
        if path in too_new(version):
            continue
        out[f'assets/minecraft/models/item/custom/{path}.json'] = to_json({'parent': f'{NAMESPACE}:item/{path}'})
    for model in MODELS:
        path = path_for(model, version)
        items = [item if is_modded(item) else f'minecraft:{item}'
                 for item in model['items'] if exists_in(item, version)]
        handled = [name for other in MODELS if set(other['items']) & set(model['items']) for name in other['names']]
        cit_only = [item for item in model.get('cit_items', []) if item not in items]
        for suffix, group, known in (('', items, handled), ('_cit_only', cit_only, ())):
            for index, name in enumerate(model['names'] if group else []):
                out[f'{CIT}/{model["model"].replace("/", "_")}_{index}{suffix}.properties'] = cit_rule(
                    ' '.join(group), path, cit_name(name, version, known))
    return out


def cit_id_files(item, models, version):
    """Rules that select by CustomModelData, for items without a vanilla model."""
    label = item.replace(':', '_').replace('/', '_')
    return {f'{CIT}/id_{label}_{code}.properties': cit_rule(item, path, cit_id(code, version))
            for path, code, _ in models}


# --- Entry points -----------------------------------------------------------

def definition_file(item, models, version, original=None):
    namespace, _, name = (item if is_modded(item) else f'minecraft:{item}').partition(':')
    path = f'assets/{namespace}/items/{name}.json'
    if (ROOT / path).exists():
        raise ValueError(f'{path} already exists; delete it, the build generates this file')
    return {path: to_json(item_definition(item, models, version, original))}


def generate(version):
    files = cit_files(version)
    for item in configured_items():
        if not exists_in(item, version):
            continue
        models = models_for(item, version)
        if at_least(version, ITEM_DEFINITIONS):
            files.update(definition_file(item, models, version))
            continue
        model = None if is_modded(item) else legacy_model(item, version)
        if model:
            files[f'assets/minecraft/models/item/{item}.json'] = to_json(model)
        else:
            files.update(cit_id_files(item if is_modded(item) else f'minecraft:{item}', models, version))
    return files


def generate_copy(item, like, version, original=None):
    """Give a modded item every model that `like` has (the --weapon option).
    `original` is the mod's own item definition, if it has one."""
    models = models_for(like, version)
    label = item.replace(':', '_').replace('/', '_')
    files = {}
    for path, _, names in models:
        for index, name in enumerate(names):
            files[f'{CIT}/extra_{label}_{path.replace("/", "_")}_{index}.properties'] = cit_rule(
                item, path, cit_name(name, version, [n for _, _, known in models for n in known]))
    files.update(definition_file(item, models, version, original) if at_least(version, ITEM_DEFINITIONS)
                 else cit_id_files(item, models, version))
    return files

#!/usr/bin/env python3
"""Build the datapack of the Dragonslayer: recipes, its wide cut, and upgrades from killing bosses.

  python tools/dragonslayer.py                     build every version
  python tools/dragonslayer.py --version 1.21.11   build one version (repeatable)
  python tools/dragonslayer.py --check             check everything, write nothing

The ZIPs go to addons/dragonslayer/versions/. Names, lore, recipes and what it must kill are in
addons/dragonslayer/settings.json. Its stats at each level are in addons/runes/settings.json, as
dragonslayer_0, dragonslayer_1 and so on. It needs the runes addon.
"""
from __future__ import annotations

import json
import math

import runes
from addon import NEW_LOOT_KEYS, Addon, rename_loot_keys, run
from config import ROOT, at_least
from pack_files import to_json
from tenryu import BASE_ITEMS as TENRYU_ITEMS, modifier, text, wrap

ADDON = Addon(ROOT / 'addons/dragonslayer', 'Dragonslayer_Datapack', 'Dragonslayer')
SETTINGS = json.loads((ADDON.folder / 'settings.json').read_text(encoding='utf-8'))
# Inside, it is an axe: Minecraft shows its own small sweep with every sword
SWORD = 'minecraft:netherite_axe'
LOOKS = sorted({file.stem.removeprefix('cut_').rstrip('0123456789')
                for file in (ADDON.folder / 'resourcepack/assets/dragonslayer/items').glob('cut_*.json')})
LOOK_FRAMES = 7
# The pictures show 10 x 6 blocks from above. The outer edge of the cut is 4.42 blocks from the player,
# the middle of the picture 2.5. They lean like a real swing: up ahead, down to the right.
LOOK_EDGE, LOOK_MIDDLE, LOOK_ANGLE = 4.42, 2.5, 0.45
LOOK_TILT = '[-0.2228f,0.0111f,0.0487f,0.9737f]'
# Recipes only look at the kind of item, see BASE_ITEMS in tenryu.py and WILD_ITEM in runes.py
BASE_ITEMS = {'heap': 'minecraft:ravager_spawn_egg', 'hilt': 'minecraft:hoglin_spawn_egg'}
INGREDIENTS = {**BASE_ITEMS, 'echothyst': TENRYU_ITEMS['crystal']}
SWING_ANIMATION = '1.21.11'  # an item can be swung slower
ATTACK_ANIMATION = '26.3'  # the new name for that
KILLED, NOT_KILLED = '#F2DFB0', '#5C666E'


def boss_id(entity):
    return entity.split(':')[-1]


def story(lore):
    return [text(line, '#8FA6AD', italic=True) for line in wrap(lore, 170)] + [text('')]


def kill_line(name, killed):
    return text(f'✔ {name}' if killed else name, KILLED if killed else NOT_KILLED)


def level_name(level):
    name = f'dragonslayer_{level}'
    if name not in runes.SETTINGS['weapons']:
        raise ValueError(f'addons/runes/settings.json: weapons needs {name}, one level for each boss and one for none')
    return name


def sword_components(version):
    """The sword as it is crafted: nothing killed yet."""
    stats = runes.SETTINGS['weapons'][level_name(0)]
    components = {
        'minecraft:custom_data': {'dragonslayer': {}, 'weapon': level_name(0), 'runes_rev': 0},
        'minecraft:item_model': 'mcd:swords/dragonslayer',
        'minecraft:custom_name': text(SETTINGS['name'], SETTINGS['name_color'], bold=True),
        'minecraft:lore': story(SETTINGS['lore']) + [kill_line(name, False) for name in SETTINGS['must_kill'].values()],
        'minecraft:attribute_modifiers': [modifier('attack_damage', stats['damage'] - 1),
                                          modifier('attack_speed', stats['attacks_per_second'] - 4),
                                          modifier('entity_interaction_range', stats.get('reach', 0))],
        'minecraft:unbreakable': {}, 'minecraft:rarity': 'epic',
        '!minecraft:tool': {}, 'minecraft:weapon': {},  # not good at chopping wood or against shields
        'minecraft:tooltip_display': {'hidden_components': ['minecraft:unbreakable']},
    }
    if at_least(version, SWING_ANIMATION):
        name = 'attack' if at_least(version, ATTACK_ANIMATION) else 'swing'
        components[f'minecraft:{name}_animation'] = {'type': 'whack', 'duration': 12}
    return components


def item(key, version):
    """(item type, components) of one of our items."""
    if key == 'sword':
        return SWORD, sword_components(version)
    spec = SETTINGS['materials'][key]
    return BASE_ITEMS[key], {
        **runes.NO_EGG, 'minecraft:custom_data': {'dragonslayer_part': key}, 'minecraft:item_model': spec['looks_like'],
        'minecraft:custom_name': text(spec['name'], spec['name_color']), 'minecraft:rarity': 'rare',
        'minecraft:max_stack_size': 1 if key == 'hilt' else 64,
        'minecraft:lore': [text(line, 'gray', italic=True) for line in wrap(spec['lore'], 160)]}


def words(version):
    """What the $WORDS in the datapack stand for."""
    kind = 'type' if at_least(version, NEW_LOOT_KEYS) else 'function'
    bosses = {boss_id(entity): name for entity, name in SETTINGS['must_kill'].items()}

    def held(boss):
        return f'if items entity @s weapon.mainhand *[custom_data~{{dragonslayer:{{{boss}:1b}}}}]'
    lines = []
    for boss, name in bosses.items():
        for test, killed in ((held(boss), True), (held(boss).replace('if', 'unless', 1), False)):
            lines.append(f'execute {test} run data modify storage dragonslayer: show.lore append value '
                         + runes.snbt(kill_line(name, killed)))
    cut = SETTINGS['wide_cut']
    if not 10 <= cut['angle_degrees'] <= 180:
        raise ValueError('addons/dragonslayer/settings.json: angle_degrees must be from 10 to 180')
    if cut['look'] not in LOOKS:
        raise ValueError(f'addons/dragonslayer/settings.json: look must be one of {", ".join(LOOKS)}')
    size = 1 / (LOOK_EDGE * math.cos(LOOK_ANGLE))  # leaning makes it look shorter
    return {
        '$CUT_PERCENT': cut['percent_of_hit'], '$CUT_PAST': round(cut['blocks_past_the_mob'] * 100), '$CUT_SIDE': f'{90 - cut["angle_degrees"] / 2:g}',
        '$LOOK_TILT': f'{{left_rotation:{LOOK_TILT},right_rotation:[0f,0f,0f,1f],'
                      'scale:[$(scale)f,$(scale)f,$(scale)f],'
                      'translation:[0f,0f,0f]}',
        '$LOOK_SCALE': round(size * 10 / 3 * 10000),
        '$LOOK_AHEAD': round(size * LOOK_MIDDLE * math.cos(LOOK_ANGLE) * 10000), '$LOOK_FRAMES': LOOK_FRAMES,
        '$LOOKS': runes.snbt({name: True for name in LOOKS}), '$LOOK_NAMES': ', '.join(LOOKS), '$DEFAULT_LOOK': cut['look'],
        '$REMEMBER': f'{{{kind}:"minecraft:set_custom_data",tag:{{dragonslayer:{{$(id):1b}}}}}}',
        '$LORE': runes.snbt(story(SETTINGS['lore'])), '$FINISHED_LORE': runes.snbt(story(SETTINGS['finished_lore'])),
        '$COUNT_KILLS': '\n'.join(f'execute {held(boss)} run scoreboard players add #level dragonslayer 1' for boss in bosses),
        '$KILL_LINES': '\n'.join(lines), '$LAST_LEVEL': len(bosses),
        '$NEW_LEVEL': f'[{{{kind}:"minecraft:set_custom_data",tag:{{weapon:"dragonslayer_$(level)",runes_rev:0}}}},'
                      f'{{{kind}:"minecraft:set_lore",mode:"replace_all",lore:$(lore)}}]',
    }


def datapack(version):
    """The finished datapack as {path: bytes}."""
    for level in range(len(SETTINGS['must_kill']) + 1):
        level_name(level)
    files = ADDON.datapack(version, words(version))
    for key in (*SETTINGS['materials'], 'sword'):
        item_id, components = item(key, version)
        table = runes.loot_table(item_id, components)
        files[f'data/dragonslayer/loot_table/{key}.json'] = to_json(
            rename_loot_keys(table) if at_least(version, NEW_LOOT_KEYS) else table)
        spec = SETTINGS['recipes'][key]
        files[f'data/dragonslayer/recipe/{key}.json'] = to_json({
            'type': 'minecraft:crafting_shaped', 'category': 'equipment', 'pattern': spec['pattern'],
            'key': {letter: INGREDIENTS.get(value, value) if isinstance(value, str) else value
                    for letter, value in spec['key'].items()},
            'result': {'id': item_id, 'count': 1, 'components': components}})
    tag = ('#' if at_least(version, NEW_LOOT_KEYS) else '') + 'dragonslayer:blows'
    for entity, name in SETTINGS['must_kill'].items():
        path = f'kill/{boss_id(entity)}'
        files[f'data/dragonslayer/advancement/{path}.json'] = to_json({
            'criteria': {'it': {'trigger': 'minecraft:player_killed_entity', 'conditions': {
                'entity': runes.killed(version, entity), 'killing_blow': {'tags': [{'id': tag, 'expected': True}]}}}},
            'rewards': {'function': f'dragonslayer:{path}'}})
        files[f'data/dragonslayer/function/{path}.mcfunction'] = (
            f'advancement revoke @s only dragonslayer:{path}\n'
            f'function dragonslayer:killed {{id:"{boss_id(entity)}",name:"{name}"}}\n').encode()
    files['data/dragonslayer/advancement/recipes.json'] = to_json({
        **runes.unlock('minecraft:lodestone', []),
        'rewards': {'recipes': [f'dragonslayer:{key}' for key in SETTINGS['recipes']]}})
    return files


if __name__ == '__main__':
    raise SystemExit(run(__doc__, ADDON, datapack))

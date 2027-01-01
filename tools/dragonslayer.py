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
from tenryu import BASE_ITEMS as TENRYU_ITEMS, LONGEST_LINE, TOOLTIP_WIDTH, modifier, space, text, text_width, wrap

ADDON = Addon(ROOT / 'addons/dragonslayer', 'Dragonslayer_Datapack', 'Dragonslayer')
SETTINGS = json.loads((ADDON.folder / 'settings.json').read_text(encoding='utf-8'))
# Inside, it is a music disc. Minecraft shows its own small sweep with every sword, and decides by
# the kind of item what can be enchanted, so this must be one that is no weapon, is in no recipe and
# does nothing when it is used. Only this disc can get the enchantments of swords besides real swords.
SWORD = 'minecraft:music_disc_11'
SWORD_KIND = {'!minecraft:jukebox_playable': {}, 'minecraft:enchantable': {'value': 15}}  # 15 like netherite
MELEE_TAG = '1.21.11'  # item tag enchantable/melee_weapon; before, there was enchantable/sword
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
KILLED, NOT_KILLED, STORY, LABEL = '#F2DFB0', '#66646B', '#A8928F', '#A8928F'

# The tooltip art (textures/gui/sprites/tooltip) has one frame for each number of kills, drawn for
# this many lines of text (the last one keeps the art from being cut off at the bottom of the screen). The first line is a piece of sky that hides the real name; the name is
# repeated below the sword.
TOOLTIP_LINES, NAME_LINE, SUBTITLE_LINE, STORY_LINE, STATS_LINE, BOSS_LINE = 21, 8, 9, 11, 15, 16
LONGEST_NAME = 94  # what the piece of sky can hide
BOSS_PICTURES = ('elder_guardian', 'warden', 'wither', 'ender_dragon')  # in textures/font/bosses.png
BOSS_ROWS = ((0, 3), (1, 2))  # columns: these fit next to each other
PICTURE_WIDTH, COLUMN_GAP = 15, 10
HIDDEN = {'hidden_components': ['minecraft:attribute_modifiers', 'minecraft:enchantments', 'minecraft:unbreakable']}
# Raise this when the tooltip or the kind of item changes: swords made before are updated when they are held
TOOLTIP_VERSION = 2


def boss_id(entity):
    return entity.split(':')[-1]


def picture(chars):
    return {**space(0), 'text': chars, 'font': 'dragonslayer:tooltip'}


def lower(part, font='lower'):
    """The same text further down: 3 pixels, or 7 with the font `lowest`."""
    return {**part, 'font': f'dragonslayer:{font}'}


def line(*parts):
    """All lines have the same form, because commands put them together in one list."""
    return {'text': '', 'extra': list(parts)} if parts else {'text': ''}


def centred(part):
    width = text_width(part['text'], part['bold'])
    if (TOOLTIP_WIDTH + width) // 2 > LONGEST_LINE:
        raise ValueError(f'addons/dragonslayer/settings.json: this is too long for the tooltip: {part["text"]}')
    return line(space((TOOLTIP_WIDTH - width) // 2), part)


def real_name():
    name = text(SETTINGS['name'], SETTINGS['name_color'], bold=True)
    width = text_width(name['text'], True)
    if width > LONGEST_NAME:
        raise ValueError('addons/dragonslayer/settings.json: this name is too long for the tooltip')
    # The same space on both sides, so that it is centred everywhere else
    side = space((LONGEST_LINE - width) // 2)
    return line(side, name, side)


def sky(level):
    return line(picture(chr(0xE050 + level)))


def boss_line(row, killed):
    """Two bosses next to each other; `killed` says for each if it is dead."""
    names = list(SETTINGS['must_kill'].values())
    columns = [max(text_width(names[boss]) for boss in column) for column in BOSS_ROWS]
    total = sum(columns) + 2 * PICTURE_WIDTH + COLUMN_GAP
    start = (TOOLTIP_WIDTH - total) // 2
    if start < 0 or start + total > LONGEST_LINE:
        raise ValueError('addons/dragonslayer/settings.json: the names in must_kill are too long for the tooltip')
    parts = [space(start)]
    for column, dead in enumerate(killed):
        boss = BOSS_ROWS[column][row]
        name = text(names[boss], KILLED if dead else NOT_KILLED)
        parts += [picture(chr(0xE060 + 16 * row + 4 * dead + boss)), lower(name, 'lowest' if row else 'lower')]
        if column == 0:
            parts.append(space(columns[0] - text_width(names[boss]) + COLUMN_GAP))
    return line(*parts)


def stats_layout(digits, decimal, crit_digits):
    """Space in front of the line with the stats, and between them, for numbers of this length."""
    shown = '8' * digits + ('.8' if decimal else '') + ' Damage' + '8' * crit_digits + '% Crit' + '0.8 Speed'
    for gap in (8, 4):
        width = text_width(shown) + 2 * gap
        if (TOOLTIP_WIDTH + width) // 2 <= LONGEST_LINE:
            return (TOOLTIP_WIDTH - width) // 2, gap
    return max(0, LONGEST_LINE - width), gap


def stats_line(damage, crit, speed, before, between, label=LABEL):
    return line(before, text(damage), text(' Damage', label), between, text(f'{crit}%'), text(' Crit', label),
                between, text(speed), text(' Speed', label))


def lore(level):
    """All lines of the tooltip, with no boss killed and the stats of this level."""
    finished = level == len(SETTINGS['must_kill'])
    story = wrap(SETTINGS['finished_lore' if finished else 'lore'], 2 * LONGEST_LINE - TOOLTIP_WIDTH)
    if len(story) > 3:
        raise ValueError(f'addons/dragonslayer/settings.json: this lore needs more than 3 lines: {" ".join(story)}')
    lines = [line()] * TOOLTIP_LINES
    lines[0] = sky(level)
    lines[NAME_LINE] = centred(text(SETTINGS['name'], SETTINGS['name_color'], bold=True))
    lines[SUBTITLE_LINE] = centred(lower(text(SETTINGS['finished_subtitle' if finished else 'subtitle'],
                                              SETTINGS['subtitle_color'])))
    for index, words_ in enumerate(story):
        part = text(words_, STORY, italic=True)
        lines[STORY_LINE + index + (len(story) == 1)] = centred(lower(part) if len(story) == 2 else part)
    stats = runes.SETTINGS['weapons'][level_name(level)]
    damage, crit = f'{stats["damage"]:g}', f'{stats["crit_chance"]:g}'
    before, between = stats_layout(len(damage.split('.')[0]), '.' in damage, len(crit))
    lines[STATS_LINE] = stats_line(damage, crit, f'{stats["attacks_per_second"]:.1f}', space(before), space(between))
    for row in (0, 1):
        lines[BOSS_LINE + row] = boss_line(row, (False, False))
    return lines


def level_name(level):
    name = f'dragonslayer_{level}'
    if name not in runes.SETTINGS['weapons']:
        raise ValueError(f'addons/runes/settings.json: weapons needs {name}, one level for each boss and one for none')
    return name


def sword_components(version):
    """The sword as it is crafted: nothing killed yet."""
    stats = runes.SETTINGS['weapons'][level_name(0)]
    components = {
        'minecraft:custom_data': {'dragonslayer': {}, 'weapon': level_name(0), 'runes_rev': 0,
                                  'dragonslayer_tooltip': TOOLTIP_VERSION},
        'minecraft:item_model': 'mcd:swords/dragonslayer',
        'minecraft:custom_name': real_name(), 'minecraft:lore': lore(0),
        'minecraft:tooltip_style': 'dragonslayer:kills_0',
        'minecraft:attribute_modifiers': [modifier('attack_damage', stats['damage'] - 1),
                                          modifier('attack_speed', stats['attacks_per_second'] - 4),
                                          modifier('entity_interaction_range', stats.get('reach', 0))],
        'minecraft:unbreakable': {}, 'minecraft:rarity': 'epic',
        **SWORD_KIND, 'minecraft:weapon': {},
        'minecraft:tooltip_display': HIDDEN,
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


def length_lines(storage):
    """Commands that put the spaces for `stats_line` into `storage`. Each length of the numbers needs its
    own space in front, so that the line stays centred."""
    lengths = []
    for digits, damage in ((1, '..9'), (2, '10..99'), (3, '100..')):
        for decimal in (False, True) if digits < 3 else (False,):
            for crit_digits, crit in ((1, '..9'), (2, '10..99'), (3, '100..')):
                before, between = stats_layout(digits, decimal, crit_digits)
                lengths.append(f'execute if score #whole runes matches {damage} if score #crit {storage} matches {crit} '
                               f'{"unless" if decimal else "if"} data storage {storage}: stats{{decimal:""}} run data modify '
                               f'storage {storage}: stats merge value {{before:"{space(before)["text"]}",'
                               f'between:"{space(between)["text"]}"}}')
    return '\n'.join(lengths)


def decimal_lines(storage):
    """Commands that put the decimal of the damage into `storage`, if there is one and room for it."""
    return '\n'.join(f'execute if score #whole runes matches ..99 if data storage runes: show{{tenth:{tenth}}} run '
                     f'data modify storage {storage}: stats.decimal set value ".{tenth}"' for tenth in range(1, 10))


def words(version):
    """What the $WORDS in the datapack stand for."""
    kind = 'type' if at_least(version, NEW_LOOT_KEYS) else 'function'
    bosses = {boss_id(entity): name for entity, name in SETTINGS['must_kill'].items()}

    def held(boss):
        return f'if items entity @s weapon.mainhand *[custom_data~{{dragonslayer:{{{boss}:1b}}}}]'
    ids = list(bosses)
    boss_lines = []
    for row in (0, 1):
        left, right = (held(ids[column[row]]) for column in BOSS_ROWS)
        for killed in ((False, True), (True, False), (True, True)):
            test = ' '.join(t if dead else t.replace('if', 'unless', 1) for t, dead in zip((left, right), killed))
            boss_lines.append(f'execute {test} run data modify storage dragonslayer: show.lore[{BOSS_LINE + row}] '
                              f'set value {runes.snbt(boss_line(row, killed))}')
    shown = stats_line('$(whole)$(decimal)', '$(crit)', '$(speed).$(speed_tenth)',
                       {**space(0), 'text': '$(before)'}, {**space(0), 'text': '$(between)'})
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
        '$LORE': '\n'.join(f'execute if score #level dragonslayer matches {level} run data modify storage dragonslayer: '
                           f'show.lore set value {runes.snbt(lore(level))}' for level in range(len(bosses) + 1)),
        '$COUNT_KILLS': '\n'.join(f'execute {held(boss)} run scoreboard players add #level dragonslayer 1' for boss in bosses),
        '$BOSS_LINES': '\n'.join(boss_lines), '$TOOLTIP_VERSION': TOOLTIP_VERSION,
        # Keeps everything on the item, also its enchantments
        '$NEW_LEVEL': f'[{{{kind}:"minecraft:set_item",item:"{SWORD}"}},'
                      f'{{{kind}:"minecraft:set_components",components:{runes.snbt(SWORD_KIND)}}},'
                      f'{{{kind}:"minecraft:set_custom_data",tag:{{weapon:"dragonslayer_$(level)",runes_rev:0,'
                      f'dragonslayer_tooltip:{TOOLTIP_VERSION}}}}},'
                      f'{{{kind}:"minecraft:set_components",components:{{"minecraft:tooltip_style":"dragonslayer:kills_$(level)",'
                      f'"minecraft:tooltip_display":{runes.snbt(HIDDEN)}}}}},'
                      f'{{{kind}:"minecraft:set_lore",mode:"replace_all",lore:$(lore)}}]',
        # Only if nobody renamed the sword
        '$OLD_NAME': runes.snbt(text(SETTINGS['name'], SETTINGS['name_color'], bold=True)),
        '$SET_NAME': f'{{{kind}:"minecraft:set_components",components:{{"minecraft:custom_name":{runes.snbt(real_name())}}}}}',
        '$DECIMALS': decimal_lines('dragonslayer'), '$LENGTHS': length_lines('dragonslayer'),
        '$STATS': f'{{{kind}:"minecraft:set_lore",mode:"replace_section",offset:{STATS_LINE},size:1,lore:[{runes.snbt(shown)}]}}',
    }


def datapack(version):
    """The finished datapack as {path: bytes}."""
    for level in range(len(SETTINGS['must_kill']) + 1):
        level_name(level)
    if tuple(map(boss_id, SETTINGS['must_kill'])) != BOSS_PICTURES:
        raise ValueError('addons/dragonslayer/settings.json: the tooltip has pictures for these bosses only, in this order: '
                         + ', '.join(BOSS_PICTURES))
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
    melee = 'melee_weapon' if at_least(version, MELEE_TAG) else 'sword'
    for name in (melee, 'fire_aspect', 'sharp_weapon', 'weapon', 'durability', 'vanishing'):
        files[f'data/minecraft/tags/item/enchantable/{name}.json'] = to_json({'values': [SWORD]})
    files['data/dragonslayer/advancement/recipes.json'] = to_json({
        **runes.unlock('minecraft:lodestone', []),
        'rewards': {'recipes': [f'dragonslayer:{key}' for key in SETTINGS['recipes']]}})
    return files


if __name__ == '__main__':
    raise SystemExit(run(__doc__, ADDON, datapack))

#!/usr/bin/env python3
"""Build the datapack that gives renamed weapons their own tooltips.

  python tools/tooltips.py                     build every version
  python tools/tooltips.py --version 1.21.11   build one version (repeatable)
  python tools/tooltips.py --check             check everything, write nothing

The ZIPs go to addons/tooltips/versions/. Texts and colors are in addons/tooltips/settings.json, the
names and IDs of the weapons in pack.json. build_pack.py adds the art to the resource pack.
"""
from __future__ import annotations

import json

import dragonslayer
import runes
from addon import NEW_LOOT_KEYS, Addon, run
from config import MODELS, NAMESPACE, ROOT, at_least, name_variants
from dragonslayer import HIDDEN, LONGEST_LINE, TOOLTIP_WIDTH, line, lower, space, stats_layout, stats_line, text, text_width
from runes import snbt
from tenryu import wrap

ADDON = Addon(ROOT / 'addons/tooltips', 'Weapon_Tooltips_Datapack', 'Weapon tooltips')
SETTINGS = json.loads((ADDON.folder / 'settings.json').read_text(encoding='utf-8'))
# Raise this when the tooltips change: weapons that have an older one get the new one
REVISION = 3

# The art (textures/gui/sprites/tooltip) is drawn for this many lines of text, with one for enchantments.
# More of those make it longer: the game repeats a few rows of the frame. The first line is a piece of the
# picture that hides the real name; the name is repeated below the weapon. The last two lie behind the
# lower edge, and keep the art from being cut off at the bottom of the screen.
LINES, NAME_LINE, SUBTITLE_LINE, STORY_LINE, DIVIDER_LINE, STATS_LINE, ENCHANTMENT_LINE = 19, 8, 9, 11, 14, 15, 16
DIVIDER_START = 18  # its picture is 141 pixels wide
PICTURE_LINES = 8  # a tooltip without a picture ("picture": false) has so many lines less
LONGEST_NAME = 84  # what the piece of the picture can hide
PIECES = ('aatrox', 'guts', 'varus', 'old_varus', 'enders_wrath', 'scanner')  # in textures/font/hide_name.png and hide_edge.png
COLUMN_GAP = 10
CURSE = '#FF5A5A'
SLOTS = [*(f'container.{slot}' for slot in range(36)), 'weapon.offhand']

# Shown in this order, curses last. The number is the highest level: Minecraft leaves out the I when there is only one.
ENCHANTMENTS = {
    'sharpness': 5, 'smite': 5, 'bane_of_arthropods': 5, 'power': 5, 'density': 5, 'breach': 4, 'impaling': 5,
    'sweeping_edge': 3, 'knockback': 2, 'punch': 2, 'fire_aspect': 2, 'flame': 1, 'looting': 3, 'infinity': 1,
    'wind_burst': 3, 'lunge': 3, 'multishot': 1, 'piercing': 4, 'quick_charge': 3, 'loyalty': 3, 'riptide': 3,
    'channeling': 1, 'efficiency': 5, 'silk_touch': 1, 'fortune': 3, 'luck_of_the_sea': 3, 'lure': 3,
    'protection': 4, 'fire_protection': 4, 'blast_protection': 4, 'projectile_protection': 4, 'feather_falling': 4,
    'thorns': 3, 'respiration': 3, 'aqua_affinity': 1, 'depth_strider': 3, 'frost_walker': 2, 'soul_speed': 3,
    'swift_sneak': 3, 'unbreaking': 3, 'mending': 1, 'binding_curse': 1, 'vanishing_curse': 1}
NAMES = {'binding_curse': 'Curse of Binding', 'vanishing_curse': 'Curse of Vanishing',
         'bane_of_arthropods': 'Bane of Arthropods', 'luck_of_the_sea': 'Luck of the Sea'}
NUMERALS = ('', 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X')


def weapons():
    """{key: (settings, names in an anvil, {item: ID})} of every weapon that is still in pack.json."""
    models = {model['model']: model for model in MODELS}
    return {key: (spec, [s for name in models[spec['model']]['names'] for s in name_variants(name)],
                  {item: code for item, code in models[spec['model']]['items'].items() if ':' not in item})
            for key, spec in SETTINGS.items() if spec['model'] in models}


def centred(part):
    width = text_width(part['text'], part['bold'])
    if (TOOLTIP_WIDTH + width) // 2 > LONGEST_LINE:
        raise ValueError(f'addons/tooltips/settings.json: this is too long for the tooltip: {part["text"]}')
    return line(space((TOOLTIP_WIDTH - width) // 2), part)


def facts_line(spec):
    """The line below the story, for items that are no sword."""
    facts = [(f'{value} ' if value else '', label) for value, label in spec['stats']]
    width = text_width('  '.join(value + label for value, label in facts))
    if (TOOLTIP_WIDTH + width) // 2 > LONGEST_LINE:
        raise ValueError(f'addons/tooltips/settings.json: these stats are too long for the tooltip: {facts}')
    parts = [space((TOOLTIP_WIDTH - width) // 2)]
    for index, (value, label) in enumerate(facts):
        parts += [text(('  ' if index else '') + value), text(label, spec['lore_color'])]
    return line(*parts)


def base_stats(spec, item, with_crit):
    """The stats of a sword. The crit chance comes from the runes addon, which not everyone has."""
    stats = runes.SETTINGS['weapons'][f'minecraft:{item}']
    damage, speed = f'{stats["damage"]:g}', f'{stats["attacks_per_second"]:.1f}'
    if not with_crit:
        return facts_line({**spec, 'stats': [[damage, 'Damage'], [speed, 'Speed']]})
    before, between = stats_layout(len(damage.split('.')[0]), '.' in damage, len(f'{stats["crit_chance"]:g}'))
    return stats_line(damage, f'{stats["crit_chance"]:g}', speed, space(before), space(between), spec['lore_color'])


def lore(key, spec, item):
    story = wrap(spec['lore'], 2 * LONGEST_LINE - TOOLTIP_WIDTH)
    if len(story) > 3:
        raise ValueError(f'addons/tooltips/settings.json: this lore needs more than 3 lines: {spec["lore"]}')
    lines = [line()] * LINES
    piece = {**space(0), 'font': 'tooltips:tooltip'}
    lines[0] = line({**piece, 'text': chr(0xE050 + PIECES.index(key))})
    # The edge of the same piece, 3 pixels further left: anvils write names in italics, which lean over it
    lines[1] = line({**space(0), 'text': '\ue110\ue111'}, {**piece, 'text': chr(0xE060 + PIECES.index(key))})
    lines[DIVIDER_LINE] = line(space(DIVIDER_START), {**piece, 'text': chr(0xE070 + PIECES.index(key))})
    lines[NAME_LINE] = centred(text(spec['name'], spec['name_color'], bold=True))
    lines[SUBTITLE_LINE] = centred(lower(text(spec['subtitle'], spec['subtitle_color'])))
    for index, words_ in enumerate(story):
        part = text(words_, spec['lore_color'], italic=True)
        lines[STORY_LINE + index + (len(story) == 1)] = centred(lower(part) if len(story) == 2 else part)
    lines[STATS_LINE] = base_stats(spec, item, True) if spec['stats'] == 'sword' else facts_line(spec)
    if spec.get('picture', True):
        return lines
    # Here the upper edge of the frame hides the real name. Its pieces hang on lines further down, because
    # the first line is the visible name already.
    lines = lines[PICTURE_LINES:]
    lines[2] = line({**piece, 'text': '\ue080'})
    lines[DIVIDER_LINE - PICTURE_LINES] = line({**space(0), 'text': '\ue110\ue111'}, {**piece, 'text': '\ue081'},
                                               space(DIVIDER_START - 1), lines[DIVIDER_LINE - PICTURE_LINES]['extra'][1])
    return lines


def moved_up(spec):
    return 0 if spec.get('picture', True) else PICTURE_LINES


def tests(key, names, code):
    """Item conditions: (should get this tooltip, has it but should not)."""
    own_id = f'custom_model_data={{floats:[{code}f]}}'
    named = [f'custom_name={json.dumps(name, ensure_ascii=False)}' for name in names]
    current = f'custom_data~{{tooltips:{{weapon:"{key}",revision:{REVISION}}}}}'
    # The ID alone counts too, and another ID makes the item look like something else
    wanted = [f'[{"|".join(named)},!custom_model_data|{own_id},!{current}]', f'[{own_id},!custom_name,!{current}]']
    wrong = (f'[custom_data~{{tooltips:{{weapon:"{key}"}}}},{",".join("!" + name for name in named)},'
             f'!{own_id}|custom_name]')
    return wanted, wrong


def worn(spec, kind, item):
    """(what turns the item into armor with its own look, what undoes it) for a weapon with `worn` in its settings.
    The armor does not protect, but it takes the enchantments of the armor it is made from."""
    if 'worn' not in spec:
        return [], []
    armor = spec['worn']
    return ([{kind: 'minecraft:set_item', 'item': f'minecraft:{armor["armor"]}'},
             {kind: 'minecraft:set_components', 'components': {
                 'minecraft:equippable': {'slot': armor['slot'], 'asset_id': armor['looks'],
                                          'equip_sound': armor['sound'], 'damage_on_hurt': False},
                 'minecraft:item_model': f'{NAMESPACE}:{spec["model"]}', 'minecraft:attribute_modifiers': [],
                 '!minecraft:max_damage': {}, '!minecraft:damage': {}, 'minecraft:max_stack_size': armor['stack']}}],
            [{kind: 'minecraft:set_components', 'components': {
                '!minecraft:equippable': {}, 'minecraft:item_model': f'minecraft:{item}',
                'minecraft:max_stack_size': armor['stack']}}])


def kinds(key, spec, names, items):
    """(name of its functions, item it is now, item without a tooltip, conditions) of everything that is this weapon."""
    for item, code in items.items():
        wanted, wrong = tests(key, names, code)
        yield f'{key}_{item}', item, item, wanted, wrong
        if 'worn' in spec:  # armor of that kind with the same name is not ours
            ours = f'[custom_data~{{tooltips:{{weapon:"{key}"}}}},'
            yield f'{key}_{item}_worn', spec['worn']['armor'], item, [ours + test[1:] for test in wanted], wrong


def words(version):
    """What the $WORDS in the datapack stand for."""
    kind = 'type' if at_least(version, NEW_LOOT_KEYS) else 'function'
    table = []
    for name, highest in ENCHANTMENTS.items():
        shown = NAMES.get(name) or name.replace('_', ' ').title()
        color = f',color:"{CURSE}"' if name.endswith('curse') else ''
        table.append(f'execute if data storage tooltips: one.enchantments."minecraft:{name}" run function '
                     f'tooltips:enchantments/add {{id:"minecraft:{name}",name:"{shown}",width:{text_width(shown)},'
                     f'single:{int(highest == 1)},more:{{{color[1:]}}}}}')
    return {
        '$SPACES': snbt([space(width)['text'] for width in range(TOOLTIP_WIDTH // 2 + 1)]),
        '$NUMERALS': snbt([{'level': f' {n}' if n else '', 'level_width': text_width(f' {n}') if n else 0} for n in NUMERALS]),
        '$MAX_NUMERAL': len(NUMERALS) - 1, '$DIGIT_TWO': 4 + 6 * 2, '$DIGIT_THREE': 4 + 6 * 3,
        '$ENCHANTMENTS': '\n'.join(table), '$WIDTH': TOOLTIP_WIDTH,
        '$GAP': COLUMN_GAP, '$PAIR_MAX': 2 * LONGEST_LINE - TOOLTIP_WIDTH,
        '$PAIR': snbt(line({**space(0), 'text': '$(before)'}, text('$(name)$(level)', '$(color)'),
                           space(COLUMN_GAP), text('$(name_b)$(level_b)', '$(color_b)'))),
        '$SINGLE': snbt(line({**space(0), 'text': '$(before)'}, text('$(name)$(level)', '$(color)'))),
        '$EMPTY_LINE': snbt(line()),
        '$WRITE_ENCHANTMENTS': f'[{{{kind}:"minecraft:set_lore",mode:"replace_section",offset:$(line),'
                               f'size:$(old_rows),lore:$(rows)}},{{{kind}:"minecraft:set_custom_data",'
                               'tag:{tooltips:{rows:$(new_rows),enchantments:[$(enchantments)]}}}]',
        '$STATS_SHOWN': f'{{{kind}:"minecraft:set_custom_data",tag:{{tooltips:{{stats_shown:1b}}}}}}',
        '$DECIMALS': dragonslayer.decimal_lines('tooltips'), '$LENGTHS': dragonslayer.length_lines('tooltips'),
        '$STATS': f'{{{kind}:"minecraft:set_lore",mode:"replace_section",offset:{STATS_LINE},size:1,lore:['
                  + snbt(stats_line('$(whole)$(decimal)', '$(crit)', '$(speed).$(speed_tenth)',
                                    {**space(0), 'text': '$(before)'}, {**space(0), 'text': '$(between)'}, '$(label)')) + ']}',
        '$CHECK': '\n'.join(
            f'execute if items entity @s {where} {item}{test} run function tooltips:{job}/{name}'
            for key, (spec, names, items) in weapons().items()
            for name, item, _, wanted, wrong in kinds(key, spec, names, items)
            for job, conditions in (('take', [wrong]), ('give', wanted))
            for test in conditions for where in ('container.*', 'weapon.offhand')),
    }


def datapack(version):
    """The finished datapack as {path: bytes}."""
    files = ADDON.datapack(version, words(version))
    kind = 'type' if at_least(version, NEW_LOOT_KEYS) else 'function'
    for key, (spec, names, items) in weapons().items():
        if text_width(spec['name']) > LONGEST_NAME:
            raise ValueError(f'addons/tooltips/settings.json: this name is too long for the tooltip: {spec["name"]}')
        sword = spec['stats'] == 'sword'
        for name, item, plain_item, wanted, wrong in kinds(key, spec, names, items):
            wear, unwear = worn(spec, kind, plain_item)
            data = {'weapon': key, 'revision': REVISION, 'rows': 1, 'line': ENCHANTMENT_LINE - moved_up(spec),
                    'color': spec['enchantment_color'], 'enchantments': [{}]}
            if sword:
                data.update(label=spec['lore_color'], stats_shown=False)
            give = [*wear,
                    {kind: 'minecraft:set_components', 'components': {
                        'minecraft:tooltip_style': f'tooltips:{key}', 'minecraft:tooltip_display': HIDDEN,
                        'minecraft:item_name': spec['name']}},  # for items that only have the ID
                    {kind: 'minecraft:set_custom_data', 'tag': {'tooltips': data}},
                    {kind: 'minecraft:set_lore', 'mode': 'replace_all', 'lore': lore(key, spec, plain_item)}]
            # As if it was never there
            take = [*([{kind: 'minecraft:set_item', 'item': f'minecraft:{plain_item}'}] if item != plain_item else []),
                    *unwear,
                    {kind: 'minecraft:set_components', 'components': {
                        '!minecraft:tooltip_style': {}, 'minecraft:tooltip_display': {}, 'minecraft:lore': [],
                        'minecraft:item_name': {'translate': f'item.minecraft.{plain_item}'}}},
                    {kind: 'minecraft:set_custom_data', 'tag': {'tooltips': False}}]
            write = [f'$item modify entity @s $(slot) {snbt(give).replace(": false", ": 0b")}']
            if sword:
                plain = {kind: 'minecraft:set_lore', 'mode': 'replace_section', 'offset': STATS_LINE - moved_up(spec), 'size': 1,
                         'lore': [base_stats(spec, item, False)]}
                write.append(f'$execute unless data storage runes: normal run item modify entity @s $(slot) '
                             f'{snbt(plain).replace(": false", ": 0b")}')
            path = 'data/tooltips/function/'
            files[f'{path}write/{name}.mcfunction'] = ('\n'.join(write) + '\n').encode()
            files[f'{path}give/{name}.mcfunction'] = ('\n'.join(
                [f'execute if items entity @s {slot} {item}{test} run function tooltips:write/{name} {{slot:"{slot}"}}'
                 for test in wanted for slot in SLOTS] + ['function tooltips:enchantments']) + '\n').encode()
            modifier = snbt(take).replace(': false', ': 0b')
            files[f'{path}take/{name}.mcfunction'] = ('\n'.join(
                f'execute if items entity @s {slot} {item}{wrong} run item modify entity @s {slot} {modifier}'
                for slot in SLOTS) + '\n').encode()
    return files


if __name__ == '__main__':
    raise SystemExit(run(__doc__, ADDON, datapack))

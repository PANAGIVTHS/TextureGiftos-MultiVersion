#!/usr/bin/env python3
"""Build Tenryū's Shriek: a resource pack and a datapack, separate from TextureGiftos.

  python tools/tenryu.py                     build every version
  python tools/tenryu.py --version 1.21.11   build one version (repeatable)
  python tools/tenryu.py --check             check everything, write nothing

The ZIPs go to addons/tenryu/versions/.
Names, lore, numbers and recipes are in addons/tenryu/settings.json. The game logic is in
addons/tenryu/datapack; words like $SLASH_DAMAGE in it are filled in from the settings.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

from build_pack import write_zip
from config import PACK_FORMATS, RANGE_FORMAT, ROOT, at_least
from convert import convert
from pack_files import to_json
from validate import find_errors

FOLDER = ROOT / 'addons/tenryu'
SETTINGS = json.loads((FOLDER / 'settings.json').read_text(encoding='utf-8'))

# Minecraft version -> datapack format (pack_version in version.json of the client jar).
# 1.21.9 is the first version with every ingredient: it added the oxidized lightning rod.
DATA_FORMATS = {
    '1.21.9': (88, 0), '1.21.10': (88, 0), '1.21.11': (94, 1), '26.1': (101, 1), '26.1.1': (101, 1),
    '26.1.2': (101, 1), '26.2': (107, 1), '26.3': (121, 0), '26.4': (129, 0), '26.4.1': (129, 0),
}
USE_EFFECTS = '1.21.11'  # an item can keep its user from slowing down while right-click is held
NEW_LOOT_KEYS = '26.3'   # loot tables, item modifiers and predicates renamed some keys

# Recipes can only look at an item's type, not at its name or data. These types cannot be
# obtained in survival, so nothing else fits into the recipes.
BASE_ITEMS = {'crystal': 'minecraft:jigsaw', 'metal': 'minecraft:structure_block',
              'hilt': 'minecraft:test_instance_block', 'sheath': 'minecraft:test_block'}
SWORD = 'minecraft:netherite_sword'
TICKS = 20

# The tooltip art is drawn for a text area of this size, see mcd:gui/sprites/tooltip.
TOOLTIP_WIDTH, TOOLTIP_LINES, STATS_LINE = 176, 16, 12
# Since 26.4 the game breaks longer lines (the space in front counts too), which ruins the picture.
LONGEST_LINE = 166
NAME_SPACE = 30  # puts the hidden name behind the darkness
NARROW = {2: "!',.:;i|’", 3: '`l', 4: ' "()*I[]t{}', 5: '<>fk', 7: '@~'}
WIDTHS = {char: width for width, chars in NARROW.items() for char in chars}


def text_width(text, bold=False):
    return sum(WIDTHS.get(char, 6) + bold for char in text)


def wrap(text, limit):
    """Split text into as few lines as possible, and make those about equally long."""
    def split(width):
        lines = ['']
        for word in text.split():
            longer = f'{lines[-1]} {word}'.strip()
            if lines[-1] and text_width(longer) > width:
                lines.append(word)
            else:
                lines[-1] = longer
        return lines
    fewest = len(split(limit))
    return next(lines for lines in map(split, range(1, limit + 1)) if len(lines) <= fewest
                and max(map(text_width, lines)) <= limit)


def text(content, color='white', bold=False, italic=False):
    return {'text': content, 'color': color, 'bold': bold, 'italic': italic}


def art(chars):
    """Characters of the mcd:tenryu font: pictures, and spaces of an exact width."""
    return {'text': chars, 'font': 'mcd:tenryu', 'color': 'white', 'bold': False, 'italic': False, 'shadow_color': 0}


def space(width):
    return art(''.join(chr(0xE100 + bit) for bit in range(8) if width >> bit & 1))


def centred(*parts):
    width = sum(text_width(part['text'], part['bold']) for part in parts)
    return ['', space((TOOLTIP_WIDTH - width) // 2), *parts]


def sword_lore(sword, picture):
    """Fill the frame. The first line is a picture that hides the real name behind the
    darkness; the name is repeated further down, inside the frame."""
    story = wrap(sword['lore'], 2 * LONGEST_LINE - TOOLTIP_WIDTH)
    if len(story) > 3:
        raise ValueError(f'addons/tenryu/settings.json: this lore needs more than 3 lines: {sword["lore"]}')
    lines = [''] * TOOLTIP_LINES
    lines[0] = ['', art(picture)]
    lines[4] = centred(text(sword['name'], sword['name_color'], bold=True))
    lines[6] = centred(text(sword['subtitle'], sword['subtitle_color']))
    for index, line in enumerate(story):
        lines[8 + index] = centred(text(line, '#8FA6AD', italic=True))
    lines[STATS_LINE] = centred(text(f'{sword["damage"]:g}'), text(' Damage   ', '#8FA6AD'),
                                text(f'{sword["speed"]:g}'), text(' Speed', '#8FA6AD'))
    return lines


def modifier(attribute, amount):
    return {'type': f'minecraft:{attribute}', 'id': f'minecraft:base_{attribute}', 'amount': round(amount, 3),
            'operation': 'add_value', 'slot': 'mainhand'}


def sword_components(state, version):
    sword = SETTINGS['swords'][state]
    look = 'sealed' if state == 'sealed' else 'drawn'
    components = {
        'minecraft:custom_data': {'tenryu': state, 'tenryu_sword': True},
        'minecraft:item_model': 'mcd:tenryu/sheathed' if state == 'sealed' else 'mcd:tenryu/drawn',
        # The same space on both sides, so that it is centred everywhere else
        'minecraft:custom_name': ['', space(NAME_SPACE), text(sword['name'], sword['name_color'], bold=True),
                                  space(NAME_SPACE)],
        'minecraft:lore': sword_lore(sword, chr(0xE050 if look == 'sealed' else 0xE051)),
        'minecraft:tooltip_style': f'mcd:tenryu_{look}',
        'minecraft:tooltip_display': {'hidden_components': [
            'minecraft:attribute_modifiers', 'minecraft:enchantments', 'minecraft:unbreakable']},
        'minecraft:attribute_modifiers': [modifier('attack_damage', sword['damage'] - 1),
                                          modifier('attack_speed', sword['speed'] - 4)],
        'minecraft:unbreakable': {},
        'minecraft:rarity': 'epic',
        # Makes the game report when right-click is held. It never finishes.
        'minecraft:consumable': {'consume_seconds': 100000, 'animation': 'none', 'has_consume_particles': False,
                                 'sound': {'sound_id': 'tenryu:silence'}},
    }
    if at_least(version, USE_EFFECTS):
        components['minecraft:use_effects'] = {'can_sprint': True, 'speed_multiplier': 1.0}
    return components


def material_components(key):
    item = SETTINGS['materials'][key]
    components = {
        'minecraft:custom_data': {'tenryu': key},
        'minecraft:item_model': item['looks_like'],
        'minecraft:custom_name': text(item['name'], item['name_color']),
        'minecraft:lore': [text(line, 'gray', italic=True) for line in wrap(item['lore'], 160)],
        'minecraft:rarity': 'rare',
    }
    if key in ('hilt', 'sheath'):
        components['minecraft:max_stack_size'] = 1
    return components


def item(key, version):
    """(item type, components) of one of our items."""
    if key in BASE_ITEMS:
        return BASE_ITEMS[key], material_components(key)
    return SWORD, sword_components(key, version)


def recipe(key, spec, version):
    def ingredient(value):
        return [ingredient(v) for v in value] if isinstance(value, list) else BASE_ITEMS.get(value, value)
    item_id, components = item(key, version)
    return {'type': 'minecraft:crafting_shaped', 'category': 'equipment', 'group': 'tenryu', 'pattern': spec['pattern'],
            'key': {letter: ingredient(value) for letter, value in spec['key'].items()},
            'result': {'id': item_id, 'count': 1, 'components': components}}


def bar(most, color):
    """Commands that show the time left as 20 strokes above the hotbar."""
    lines = []
    for full in range(21):
        first, last = most * full // 20, '' if full == 20 else most * (full + 1) // 20 - 1
        strokes = [{'text': '|' * full, 'color': color}, {'text': '|' * (20 - full), 'color': 'dark_gray'}]
        lines.append(f'execute if score @s tenryu.energy matches {first}..{last} '
                     f'run title @s actionbar {json.dumps(strokes)}')
    return '\n'.join(lines)


def constants():
    slash, drawn = SETTINGS['slash'], SETTINGS['seconds_drawn'] * TICKS
    return {
        '$ENERGY_MAX': drawn, '$RECHARGE': SETTINGS['recharge_factor'],
        '$SLASH_DAMAGE': slash['damage'], '$SLASH_COST': round(slash['cost_seconds'] * TICKS),
        '$SLASH_CHARGE': round(slash['charge_seconds'] * TICKS), '$SLASH_TICKS': round(slash['range_blocks'] / 1.4),
        '$ENERGY_LAST': drawn - 1, '$ENERGY_QUARTER': drawn // 4 - 1,
        '$BAR_DRAWN': bar(drawn, SETTINGS['swords']['drawn']['subtitle_color']),
        '$BAR_SEALED': bar(drawn, SETTINGS['swords']['sealed']['subtitle_color']),
        '$SEAL_INVENTORY': '\n'.join(
            f'execute if items entity @s container.{slot} *[custom_data~{{tenryu:"drawn"}}] '
            f'run item modify entity @s container.{slot} tenryu:sealed' for slot in range(36)),
    }


def rename_loot_keys(value):
    names = {'function': 'type', 'condition': 'type', 'functions': 'modifier'}
    if isinstance(value, list):
        return [rename_loot_keys(entry) for entry in value]
    if isinstance(value, dict):  # components keep their names
        return {names.get(key, key): entry if key == 'components' else rename_loot_keys(entry)
                for key, entry in value.items()}
    return value


def resourcepack(version):
    """The finished resource pack as {path: bytes}. Works with or without TextureGiftos."""
    major, minor = PACK_FORMATS[version]
    pack = {'description': f"Tenryū's Shriek · Minecraft Java {version}"}
    if major >= RANGE_FORMAT:
        pack.update(min_format=[major, minor], max_format=[major, minor])
    else:
        pack['pack_format'] = major
    source = FOLDER / 'resourcepack'
    files = {file.relative_to(source).as_posix(): file.read_bytes() for file in source.rglob('*') if file.is_file()}
    files = convert({'pack.mcmeta': to_json({'pack': pack}), **files}, version)
    errors = find_errors(files, version, required=())
    if errors:
        raise ValueError('Cannot build a broken resource pack:\n  ' + '\n  '.join(errors[:20]))
    return files


def datapack(version):
    """The finished datapack as {path: bytes}."""
    data_format = list(DATA_FORMATS[version])
    files = {'pack.mcmeta': to_json({'pack': {
        'description': f"Tenryū's Shriek · Minecraft Java {version}",
        'min_format': data_format, 'max_format': data_format}})}
    values = constants()
    for source in sorted((FOLDER / 'datapack').rglob('*')):
        if source.is_file():
            content = source.read_text(encoding='utf-8')
            content = re.sub(r'\$[A-Z_]+', lambda m: str(values.get(m[0], m[0])), content)
            files[source.relative_to(FOLDER / 'datapack').as_posix()] = content.encode('utf-8')
    for key, spec in SETTINGS['recipes'].items():
        files[f'data/tenryu/recipe/{key}.json'] = to_json(recipe(key, spec, version))
    for key in SETTINGS['swords']:
        files[f'data/tenryu/item_modifier/{key}.json'] = to_json(
            {'function': 'minecraft:set_components', 'components': sword_components(key, version)})
    for key in [*SETTINGS['materials'], *SETTINGS['swords']]:
        item_id, components = item(key, version)
        files[f'data/tenryu/loot_table/{key}.json'] = to_json({'type': 'minecraft:command', 'pools': [{
            'rolls': 1, 'entries': [{'type': 'minecraft:item', 'name': item_id, 'functions': [
                {'function': 'minecraft:set_components', 'components': components}]}]}]})
    # What the left hand shows while the sword is drawn. Not a real item, see hand/tick.
    shown = material_components('sheath')
    shown['minecraft:custom_data'] = {'tenryu': 'left_hand'}
    files['data/tenryu/loot_table/left_hand.json'] = to_json({'type': 'minecraft:command', 'pools': [{
        'rolls': 1, 'entries': [{'type': 'minecraft:item', 'name': 'minecraft:echo_shard', 'functions': [
            {'function': 'minecraft:set_components', 'components': shown}]}]}]})
    files['data/tenryu/advancement/recipes.json'] = to_json({
        'criteria': {'has_echo_shard': {'trigger': 'minecraft:inventory_changed', 'conditions': {
            'items': [{'items': 'minecraft:echo_shard'}]}}},
        'rewards': {'recipes': [f'tenryu:{key}' for key in SETTINGS['recipes']]}})
    if at_least(version, NEW_LOOT_KEYS):
        for path in files:
            if path.startswith(('data/tenryu/loot_table/', 'data/tenryu/item_modifier/', 'data/tenryu/predicate/')):
                files[path] = to_json(rename_loot_keys(json.loads(files[path])))
    leftover = {word for data in files.values() for word in re.findall(rb'\$[A-Z_]{3,}', data)}
    if leftover:
        raise ValueError(f'addons/tenryu/datapack uses unknown words: {leftover}')
    return files


def outputs(version):
    """{ZIP path: its files} for one version."""
    folder = Path(version)
    return {folder / f'Tenryu_Resourcepack_{version}.zip': resourcepack(version),
            folder / f'Tenryu_Datapack_{version}.zip': datapack(version)}


def main(argv=None):
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--version', action='append', choices=DATA_FORMATS, metavar='VERSION',
                   help='Minecraft version to build; repeat for several (default: all)')
    p.add_argument('--check', action='store_true', help='check without writing any ZIP')
    p.add_argument('--output-dir', type=Path, default=FOLDER / 'versions', help='default: addons/tenryu/versions/')
    a = p.parse_args(argv)
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(errors='replace')  # Windows consoles cannot print every letter
    for version in a.version or DATA_FORMATS:
        try:
            for target, files in outputs(version).items():
                if not a.check:
                    write_zip(a.output_dir / target, files)
        except ValueError as exc:
            print(f'{version}: FAILED\n{exc}')
            return 1
        print(f'{version:8} OK' if a.check else f'{version:8} -> {a.output_dir / version}')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())

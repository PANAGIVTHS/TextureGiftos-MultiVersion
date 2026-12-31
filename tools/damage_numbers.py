#!/usr/bin/env python3
"""Build the damage numbers datapack: a number over everything a player hits.

  python tools/damage_numbers.py                     build every version
  python tools/damage_numbers.py --version 1.21.11   build one version (repeatable)
  python tools/damage_numbers.py --check             check everything, write nothing

Colours, sizes and limits are in addons/damage_numbers/settings.json. The ZIPs go to
addons/damage_numbers/versions/. build_pack.py adds the digits to the resource pack.
"""
from __future__ import annotations

import json

from addon import NEW_LOOT_KEYS, Addon, rename_loot_keys, run
from config import ROOT, at_least
from pack_files import to_json

ADDON = Addon(ROOT / 'addons/damage_numbers', 'Damage_Numbers_Datapack', 'Damage numbers')
SETTINGS = json.loads((ADDON.folder / 'settings.json').read_text(encoding='utf-8'))

# Characters of our fonts, see resourcepack/assets/damage_numbers/font.
CLOSER, END = '\ue001', '\ue002'  # move the next digit closer; make room on the right
LINE, BACK = 0xE100, 0xE200       # the cut under the number; go back to where it starts
MOST_DIGITS, MOST_MARKS = 5, 3
FONTS = {'white', 'gold', 'orange', 'red'}

# How far each path goes to the side (blocks), and how high it rises first.
PATHS = {'left_near': (-.8, .3), 'left_far': (-1.25, .4), 'right_near': (.8, .3), 'right_far': (1.25, .4)}
RISE_TICKS, DROP_TICKS = 7, 7
FLIGHT, FALL, FADE = RISE_TICKS + DROP_TICKS, .85, 10  # FALL: blocks it ends below its start


def path(side, rise):
    """An arc as short straight moves; the game smooths them."""
    lines = []
    for age in range(1, FLIGHT, 2):
        ticks = age + 1  # where it should be after this move
        x = side * ticks / FLIGHT
        if ticks <= RISE_TICKS:
            y = rise * (1 - (1 - ticks / RISE_TICKS) ** 2)
        else:
            y = rise - (rise + FALL) * ((ticks - RISE_TICKS) / DROP_TICKS) ** 2
        opacity = 255 if age < FADE else max(30, round(255 * (FLIGHT - age - 1) / (FLIGHT - FADE)))
        lines.append(f'execute if score @s damage_numbers.age matches {age} run data merge entity @s '
                     f'{{start_interpolation:0,interpolation_duration:3,text_opacity:{(opacity + 128) % 256 - 128}b,'
                     f'transformation:{{translation:[{x:.3f}f,{y:.3f}f,0f]}}}}')
    return '\n'.join(lines)


def commands(version):
    """What the $WORDS in the datapack stand for."""
    tiers, lines = [], []
    for index, tier in enumerate(SETTINGS['tiers']):
        marks = tier.get('marks', '')
        if set(marks) - {'!'} or len(marks) > MOST_MARKS:
            raise ValueError(f'settings.json: marks can only be up to {MOST_MARKS} "!", not {marks!r}')
        after = SETTINGS['tiers'][index + 1]['from'] - 1 if index + 1 < len(SETTINGS['tiers']) else ''
        if after != '' and after < tier['from']:
            raise ValueError('settings.json: each tier must start higher than the one before')
        amounts = f'{tier["from"]}..{after}'
        value = json.dumps({'size': tier['size'], 'font': tier['font'], 'marks': ''.join(CLOSER + m for m in marks)},
                           ensure_ascii=False)
        tiers.append(f'execute if score #amount damage_numbers matches {amounts} '
                     f'run data modify storage damage_numbers: number set value {value}')
        for digits in range(1, MOST_DIGITS + 1):
            low, high = (0 if digits == 1 else 10 ** (digits - 1)), 10 ** digits - 1
            if high < tier['from'] or after != '' and low > after:
                continue
            number = (digits - 1) * (MOST_MARKS + 1) + len(marks)
            low, high = max(low, tier['from']), high if after == '' else min(high, after)
            lines.append(f'execute if score #amount damage_numbers matches {low}..{high} run data modify '
                         f'storage damage_numbers: number.line set value "{chr(LINE + number)}{chr(BACK + number)}"')
    colors = SETTINGS['crit_colors']
    if SETTINGS['color_by'] not in ('crit', 'damage') or len(colors) < 2 or set(colors) - FONTS:
        raise ValueError(f'settings.json: color_by must be "crit" or "damage", and crit_colors some of {sorted(FONTS)}')
    crit = [f'execute if score #crits damage_numbers matches {level}{"" if level + 1 < len(colors) else ".."} '
            f'run data modify storage damage_numbers: number.font set value "{color}"' for level, color in enumerate(colors)]
    return {'$CRIT_COLORS': '\n'.join(crit), '$BY_DAMAGE': int(SETTINGS['color_by'] == 'damage'),
            '$PLAYER_ATTACK': ('#' if at_least(version, NEW_LOOT_KEYS) else '') + 'minecraft:is_player_attack',
            '$TIERS': '\n'.join(tiers), '$LINES': '\n'.join(lines), '$S': CLOSER, '$END': END,
            '$END_AGE': FLIGHT + 2, **{f'${name.upper()}': path(*shape) for name, shape in PATHS.items()}}


def datapack(version):
    """The finished datapack as {path: bytes}."""
    files = ADDON.datapack(version, commands(version))
    if at_least(version, NEW_LOOT_KEYS):
        path = 'data/damage_numbers/predicate/in_air.json'
        files[path] = to_json(rename_loot_keys(json.loads(files[path])))
    return files


if __name__ == '__main__':
    raise SystemExit(run(__doc__, ADDON, datapack))

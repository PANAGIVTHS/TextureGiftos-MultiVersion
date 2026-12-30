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

from addon import Addon, run
from config import ROOT

ADDON = Addon(ROOT / 'addons/damage_numbers', 'Damage_Numbers_Datapack', 'Damage numbers')
SETTINGS = json.loads((ADDON.folder / 'settings.json').read_text(encoding='utf-8'))

# Characters of our fonts, see resourcepack/assets/damage_numbers/font.
CLOSER, END = '\ue001', '\ue002'  # move the next digit closer; make room on the right
LINE, BACK = 0xE100, 0xE200       # the cut under the number; go back to where it starts
MOST_DIGITS, MOST_MARKS = 5, 3

# Age in ticks -> (size, height in blocks, ticks to get there, opacity)
STEPS = {1: (1.2, .12, 3, None), 4: (1, .25, 3, None), 7: (1, .6, 9, None), 15: (.8, .95, 7, 26)}


def commands():
    """What the $WORDS in the datapack stand for."""
    tiers, lines, steps = [], [], []
    for index, tier in enumerate(SETTINGS['tiers']):
        marks = tier.get('marks', '')
        if set(marks) - {'!'} or len(marks) > MOST_MARKS:
            raise ValueError(f'settings.json: marks can only be up to {MOST_MARKS} "!", not {marks!r}')
        after = SETTINGS['tiers'][index + 1]['from'] - 1 if index + 1 < len(SETTINGS['tiers']) else ''
        if after != '' and after < tier['from']:
            raise ValueError('settings.json: each tier must start higher than the one before')
        amounts = f'{tier["from"]}..{after}'
        value = json.dumps({'tier': index, 'font': tier['font'], 'marks': ''.join(CLOSER + m for m in marks)},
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
        for age, (size, height, ticks, opacity) in STEPS.items():
            scale = f'{size * tier["size"]:.3g}f'
            fade = f'text_opacity:{opacity}b,' if opacity else ''
            steps.append(f'execute if score @s[tag=damage_numbers.tier{index}] damage_numbers.age matches {age} run data '
                         f'merge entity @s {{start_interpolation:0,interpolation_duration:{ticks},{fade}transformation:'
                         f'{{translation:[0f,{height}f,0f],scale:[{scale},{scale},1f]}}}}')
    return {'$TIERS': '\n'.join(tiers), '$LINES': '\n'.join(lines), '$STEPS': '\n'.join(steps),
            '$S': CLOSER, '$END': END}


def datapack(version):
    """The finished datapack as {path: bytes}."""
    return ADDON.datapack(version, commands())


if __name__ == '__main__':
    raise SystemExit(run(__doc__, ADDON, datapack))

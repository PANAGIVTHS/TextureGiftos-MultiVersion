#!/usr/bin/env python3
"""Build the health bars datapack: a bar above every mob a player hurts.

  python tools/health_bars.py                     build every version
  python tools/health_bars.py --version 1.21.11   build one version (repeatable)
  python tools/health_bars.py --check             check everything, write nothing

Time, size and mobs without a bar are in addons/health_bars/settings.json. The ZIPs go to
addons/health_bars/versions/. build_pack.py adds the bar to the resource pack.
"""
from __future__ import annotations

import json

from addon import Addon, run
from config import ROOT

ADDON = Addon(ROOT / 'addons/health_bars', 'Health_Bars_Datapack', 'Health bars')
SETTINGS = json.loads((ADDON.folder / 'settings.json').read_text(encoding='utf-8'))

# Characters of our font, see resourcepack/assets/health_bars/font/bar.json. Every length of
# each part is one character; the one after it moves the next part to where this one ends.
LENGTH, NEXT = 48, '\ue001'
LEFT, RIGHT = '\ue010\ue002', '\ue011'
PARTS = {'red': 0xE100, 'white': 0xE200, 'dark': 0xE300}


def words():
    """What the $WORDS in the datapack stand for."""
    end = round(SETTINGS['seconds_shown'] * 20)
    if end < 20:
        raise ValueError('settings.json: seconds_shown must be at least 1')
    pieces = {part: ['', *(chr(first + length) + NEXT for length in range(1, LENGTH + 1))]
              for part, first in PARTS.items()}
    return {'$PIECES': f'data modify storage health_bars: pieces set value {json.dumps(pieces, ensure_ascii=False)}',
            '$LEFT': LEFT, '$RIGHT': RIGHT, '$SIZE': SETTINGS['size'], '$ABOVE': SETTINGS['blocks_above_eyes'],
            '$HIDDEN': ', '.join(map(json.dumps, SETTINGS['hidden_for'])), '$END': end, '$MOST': SETTINGS['most_at_once'], '$FADE': end - 8}


def datapack(version):
    """The finished datapack as {path: bytes}."""
    return ADDON.datapack(version, words())


if __name__ == '__main__':
    raise SystemExit(run(__doc__, ADDON, datapack))

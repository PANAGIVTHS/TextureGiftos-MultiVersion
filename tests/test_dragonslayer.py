"""Tests for the Dragonslayer datapack. Run: python -m unittest discover -s tests"""
import json
import re
import sys
import unittest
from pathlib import Path
from unittest import mock
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import dragonslayer
import runes
import tenryu
from addon import DATA_FORMATS
from build_pack import collect


class DragonslayerTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.files = dragonslayer.datapack('1.21.11')
        cls.functions = {path[len('data/dragonslayer/function/'):-len('.mcfunction')]: data.decode()
                         for path, data in cls.files.items() if path.endswith('.mcfunction')}

    def test_committed_zips_are_up_to_date(self):
        for version in DATA_FORMATS:
            target = dragonslayer.ADDON.zip_path(version)
            with ZipFile(target) as archive:
                self.assertTrue({n: archive.read(n) for n in archive.namelist()} == dragonslayer.datapack(version),
                                f'{target.name} is out of date. Run: python tools/dragonslayer.py')

    def test_everything_that_is_used_exists(self):
        source = '\n'.join(self.functions.values())
        for name in set(re.findall(r'function dragonslayer:([\w/]+)', source)):
            self.assertIn(name, self.functions)
        for name in set(re.findall(r'function runes:([\w/]+)', source)):
            self.assertIn(f'data/runes/function/{name}.mcfunction', runes.datapack('1.21.11'))
        self.assertIn('assets/mcd/items/swords/dragonslayer.json', collect('1.21.11'))

    def test_macro_lines_are_marked(self):
        for name, source in self.functions.items():
            for line in source.splitlines():
                if '$(' in line and not line.startswith('#'):
                    self.assertTrue(line.startswith('$'), f'{name}: {line[:80]}')

    def test_it_can_be_enchanted_like_a_sword(self):
        def tags(version):
            return {path.split('/')[-1][:-len('.json')]: json.loads(data)['values']
                    for path, data in dragonslayer.datapack(version).items() if '/enchantable/' in path}
        for version, melee in (('1.21.10', 'sword'), ('1.21.11', 'melee_weapon'), ('26.4.1', 'melee_weapon')):
            self.assertEqual(set(tags(version)), {melee, 'fire_aspect', 'sharp_weapon', 'weapon', 'durability', 'vanishing'})
            for values in tags(version).values():
                self.assertEqual(values, [dragonslayer.SWORD])
        # No sword: Minecraft would show its own sweep. No axe: normal axes must stay as they are
        self.assertNotRegex(dragonslayer.SWORD, '_(sword|axe)$')

    def test_older_swords_become_the_new_item(self):
        self.assertIn(f'item:"{dragonslayer.SWORD}"', self.functions['write'])
        self.assertIn(f'dragonslayer_tooltip:{dragonslayer.TOOLTIP_VERSION}', self.functions['tick'])

    def test_no_two_ingredients_share_an_item(self):
        used = [dragonslayer.SWORD, *dragonslayer.BASE_ITEMS.values(), *tenryu.BASE_ITEMS.values(), runes.WILD_ITEM, runes.DUST_ITEM,
                *(rune['base_item'] for rune in runes.SETTINGS['runes'].values())]
        self.assertEqual(len(used), len(set(used)))

    def test_every_boss_has_its_own_upgrade(self):
        for boss in ('elder_guardian', 'warden', 'wither', 'ender_dragon'):
            advancement = json.loads(self.files[f'data/dragonslayer/advancement/kill/{boss}.json'])
            self.assertIn(f'minecraft:{boss}', json.dumps(advancement))
            self.assertIn(f'id:"{boss}"', self.functions[f'kill/{boss}'])

    def test_every_look_has_all_its_pictures(self):
        pack = collect('1.21.11')
        self.assertEqual(dragonslayer.LOOKS, ['ink', 'steel'])
        for look in dragonslayer.LOOKS:
            for frame in range(dragonslayer.LOOK_FRAMES):
                self.assertIn(f'assets/dragonslayer/items/cut_{look}{frame}.json', pack)
        with mock.patch.dict(dragonslayer.SETTINGS['wide_cut'], look='ikn'), \
                self.assertRaisesRegex(ValueError, 'look must be one of ink, steel'):
            dragonslayer.datapack('1.21.11')

    def test_tooltip_has_its_art(self):
        pack = collect('1.21.11')
        for level in range(5):
            for part in ('background', 'frame'):
                path = f'assets/dragonslayer/textures/gui/sprites/tooltip/kills_{level}_{part}.png'
                self.assertIn(path, pack)
                scaling = json.loads(pack[f'{path}.mcmeta'])['gui']['scaling']
                # Text starts 12 pixels from the edge; the name has 2 more below it
                self.assertEqual((scaling['width'], scaling['height']),
                                 (dragonslayer.TOOLTIP_WIDTH + 24, 10 * dragonslayer.TOOLTIP_LINES + 34))
        for font in set(re.findall(r'"font": ?"dragonslayer:(\w+)"', b'\n'.join(self.files.values()).decode())):
            self.assertIn(f'assets/dragonslayer/font/{font}.json', pack)

    def test_tooltip_text_fits_its_frame(self):
        def width(part):
            if part['font'] == 'dragonslayer:tooltip':
                return dragonslayer.PICTURE_WIDTH
            return sum(1 << ord(c) - 0xE100 for c in part['text'])
        lines = [line for level in range(5) for line in dragonslayer.lore(level)[1:]]
        lines += [dragonslayer.boss_line(row, killed) for row in (0, 1) for killed in ((True, False), (True, True))]
        for line in lines:
            total = sum(width(part) if part.get('font') in ('dragonslayer:tooltip', 'tenryu:tooltip')
                        else tenryu.text_width(part['text'], part['bold']) for part in line.get('extra', []))
            self.assertLessEqual(total, tenryu.LONGEST_LINE, line)
        for digits, decimal, crit in ((1, False, 1), (2, False, 2), (2, True, 3), (3, False, 3)):
            before, between = dragonslayer.stats_layout(digits, decimal, crit)
            shown = '8' * digits + '.8' * decimal + ' Damage' + '8' * crit + '% Crit0.8 Speed'
            self.assertLessEqual(before + 2 * between + tenryu.text_width(shown), tenryu.LONGEST_LINE + 2)

    def test_other_bosses_need_pictures(self):
        bosses = {'minecraft:ghast': 'Ghast', 'minecraft:warden': 'Warden', 'minecraft:wither': 'Wither',
                  'minecraft:ender_dragon': 'Ender Dragon'}
        with mock.patch.dict(dragonslayer.SETTINGS, must_kill=bosses), \
                self.assertRaisesRegex(ValueError, 'pictures for these bosses only'):
            dragonslayer.datapack('1.21.11')

    def test_missing_level_is_explained(self):
        with mock.patch.dict(dragonslayer.SETTINGS['must_kill'], {'minecraft:ghast': 'Ghast'}), \
                self.assertRaisesRegex(ValueError, 'needs dragonslayer_5'):
            dragonslayer.datapack('1.21.11')


if __name__ == '__main__':
    unittest.main()

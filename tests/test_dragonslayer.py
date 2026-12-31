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

    def test_no_two_ingredients_share_an_item(self):
        used = [*dragonslayer.BASE_ITEMS.values(), *tenryu.BASE_ITEMS.values(), runes.WILD_ITEM, runes.DUST_ITEM,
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

    def test_missing_level_is_explained(self):
        with mock.patch.dict(dragonslayer.SETTINGS['must_kill'], {'minecraft:ghast': 'Ghast'}), \
                self.assertRaisesRegex(ValueError, 'needs dragonslayer_5'):
            dragonslayer.datapack('1.21.11')


if __name__ == '__main__':
    unittest.main()

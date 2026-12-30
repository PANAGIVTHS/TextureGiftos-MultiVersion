"""Tests for the runes datapack. Run: python -m unittest discover -s tests"""
import json
import re
import sys
import unittest
from pathlib import Path
from unittest import mock
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import runes
from addon import DATA_FORMATS
from build_pack import collect


class RuneTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.files = runes.datapack('1.21.11')
        cls.pack = collect('1.21.11')
        cls.functions = {path[len('data/runes/function/'):-len('.mcfunction')]: data.decode()
                         for path, data in cls.files.items() if path.endswith('.mcfunction')}
        cls.source = '\n'.join(cls.functions.values())

    def test_committed_zips_are_up_to_date(self):
        for version in DATA_FORMATS:
            target = runes.ADDON.zip_path(version)
            with ZipFile(target) as archive:
                self.assertTrue({n: archive.read(n) for n in archive.namelist()} == runes.datapack(version),
                                f'{target.name} is out of date. Run: python tools/runes.py')

    def test_everything_that_is_used_exists(self):
        for name in set(re.findall(r'function runes:([\w/]+)', self.source)):
            self.assertIn(name, self.functions)
        for name in set(re.findall(r'loot runes:(\w+)', self.source)):
            self.assertIn(f'data/runes/loot_table/{name}.json', self.files)
        for name in set(re.findall(r'only runes:(\w+)', self.source)):
            self.assertIn(f'data/runes/advancement/{name}.json', self.files)

    def test_every_rune_has_its_looks(self):
        everything = b'\n'.join(self.files.values()).decode()
        for model in set(re.findall(r'item_model"?[:=] ?"runes:(\w+)"', everything)):
            self.assertIn(f'assets/runes/items/{model}.json', self.pack)
        for style in set(re.findall(r'tooltip_style"?[:=] ?"runes:(\w+)"', everything)):
            self.assertIn(f'assets/runes/textures/gui/sprites/tooltip/{style}_frame.png', self.pack)

    def test_strongest_hit_is_about_40(self):
        """A crit with the best 7 runes and a perfect wild rune."""
        settings, wild = runes.SETTINGS, runes.SETTINGS['wild_rune']
        weapon, bonus = settings['weapons']['drawn'], 1 + wild['bonus_with_bad_stat_percent'] / 100

        def best(total, stat):
            return max((*total, sum(sorted(r.get(stat, 0) for r in settings['runes'].values())[-7:])))
        damage = weapon['damage'] * (1 + (best([], 'damage') + wild['ranges']['damage'][1] * bonus) / 100)
        crit = weapon['crit_damage'] * (1 + (best([], 'crit_damage') + wild['ranges']['crit_damage'][1] * bonus) / 100)
        self.assertAlmostEqual(damage * crit, 40, delta=3)

    def test_wrong_runes_are_explained(self):
        with mock.patch.dict(runes.SETTINGS['runes'], bad={'name': 'Bad', 'rarity': 'rare', 'dammage': 5}), \
                self.assertRaisesRegex(ValueError, "settings.json: rune 'bad'"):
            runes.datapack('1.21.11')

    def test_drawing_the_sword_keeps_its_runes(self):
        import tenryu
        for state in ('sealed', 'drawn'):
            modifier = json.loads(tenryu.datapack('1.21.11')[f'data/tenryu/item_modifier/{state}.json'])
            self.assertNotIn('minecraft:custom_data', modifier['functions'][0]['components'])


if __name__ == '__main__':
    unittest.main()

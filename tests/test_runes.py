"""Tests for the runes datapack. Run: python -m unittest discover -s tests"""
import json
import math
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

    def test_every_hit_fits_the_criteria(self):
        for version in ('1.21.9', '26.2', '26.4.1'):
            for name, key in (('attack', 'absolute'), ('dealt', 'dealt')):
                advancement = json.loads(runes.datapack(version)[f'data/runes/advancement/{name}.json'])
                self.assertEqual(advancement['requirements'], [list(advancement['criteria'])])  # any one is enough
                ranges = [json.loads(re.search(rf'"{key}": (\{{.*?\}})', json.dumps(it))[1])
                          for it in advancement['criteria'].values()]
                self.assertNotIn('min', ranges[0])
                self.assertNotIn('max', ranges[-1])
                for near, far in zip(ranges, ranges[1:]):
                    self.assertEqual(near['max'], far['min'])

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
        for name in set(re.findall(r'loot:"(\w+)"', self.source)):
            self.assertIn(f'data/runes/loot_table/{name}.json', self.files)
        for name in set(re.findall(r'only runes:([\w/]+)', self.source)):
            self.assertIn(f'data/runes/advancement/{name}.json', self.files)

    def test_every_rune_has_its_looks(self):
        everything = b'\n'.join(self.files.values()).decode()
        for model in set(re.findall(r'item_model"?[:=] ?"runes:(\w+)"', everything)):
            self.assertIn(f'assets/runes/items/{model}.json', self.pack)
        for style in set(re.findall(r'tooltip_style"?[:=] ?"runes:(\w+)"', everything)):
            self.assertIn(f'assets/runes/textures/gui/sprites/tooltip/{style}_frame.png', self.pack)

    def test_strongest_normal_hit_of_tenryu(self):
        """Gold, with the best 7 runes and a perfect wild rune. A reminder to update the README."""
        settings, wild = runes.SETTINGS, runes.SETTINGS['wild_rune']
        weapon, bonus = settings['tenryu_levels'][0]['drawn'], 1 + wild['bonus_with_bad_stat_percent'] / 100

        def best(stat):
            return sum(sorted(r.get(stat, 0) for r in settings['runes'].values())[-7:]) + wild['ranges'][stat][1] * bonus
        damage = weapon['damage'] * (1 + best('damage') / 100)
        self.assertAlmostEqual(damage * weapon['crit_damage'] * (1 + best('crit_damage') / 100), 34, delta=3)

    def test_recipes_never_make_dust_or_runes_from_nothing(self):
        dust = runes.SETTINGS['dust']
        for rarity, cost in dust['for_crafting'].items():
            self.assertGreater(cost, dust['from_breaking'][rarity])

    def test_two_runes_never_share_an_item(self):
        first, second = list(runes.SETTINGS['runes'].values())[:2]
        with mock.patch.dict(second, base_item=first['base_item']), \
                self.assertRaisesRegex(ValueError, 'base_item that nothing else uses'):
            runes.datapack('1.21.11')

    def test_unknown_drops_are_explained(self):
        with mock.patch.dict(runes.SETTINGS['monsters'], {'minecraft:pig': {'chance_percent': 5, 'gives': 'embr'}}), \
                self.assertRaisesRegex(ValueError, "minecraft:pig gives 'embr'"):
            runes.datapack('1.21.11')

    def test_tenryu_levels_reach_every_crit_level(self):
        """With the best crit runes: each level can reach one crit level more, up to red with !!!"""
        reached = [math.ceil(level['drawn']['crit_chance'] * 1.77 / 100) for level in runes.SETTINGS['tenryu_levels']]
        self.assertEqual(reached, [2, 3, 4, 5, 6])

    def test_wrong_base_stats_are_explained(self):
        with mock.patch.dict(runes.SETTINGS['weapons'], stick={'damage': 5}), \
                self.assertRaisesRegex(ValueError, 'settings.json: stick needs'):
            runes.datapack('1.21.11')

    def test_macro_lines_are_marked(self):
        """A line with $(...) must start with $, or the game does not fill it in."""
        for name, source in self.functions.items():
            for line in source.splitlines():
                if '$(' in line and not line.startswith('#'):
                    self.assertTrue(line.startswith('$'), f'{name}: {line[:80]}')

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

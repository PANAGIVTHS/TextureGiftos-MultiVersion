"""Tests for the damage numbers datapack. Run: python -m unittest discover -s tests"""
import json
import re
import sys
import unittest
from pathlib import Path
from unittest import mock
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import damage_numbers
from addon import DATA_FORMATS
from build_pack import collect


class DamageNumberTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.files = damage_numbers.datapack('1.21.11')
        cls.pack = collect('1.21.11')
        cls.source = '\n'.join(data.decode() for path, data in cls.files.items() if path.endswith('.mcfunction'))

    def test_committed_zips_are_up_to_date(self):
        for version in DATA_FORMATS:
            target = damage_numbers.ADDON.zip_path(version)
            with ZipFile(target) as archive:
                self.assertTrue({n: archive.read(n) for n in archive.namelist()} == damage_numbers.datapack(version),
                                f'{target.name} is out of date. Run: python tools/damage_numbers.py')

    def test_every_function_exists(self):
        used = set(re.findall(r'function damage_numbers:([\w/]+)', self.source))
        self.assertIn('spawn', used)
        for name in used:
            self.assertIn(f'data/damage_numbers/function/{name}.mcfunction', self.files)

    def test_every_amount_has_one_tier_and_one_line(self):
        number = self.files['data/damage_numbers/function/number.mcfunction'].decode()
        tiers = re.findall(r'if score #amount damage_numbers matches (\d+)\.\.(\d*) run data modify storage damage_numbers: '
                           'number set', number)
        lines = re.findall(r'#marks damage_numbers matches (\d) if score #amount damage_numbers matches (\d+)\.\.(\d+) '
                           r'run data modify storage damage_numbers: number\.line', number)
        for amount in (0, 5, 6, 9, 10, 19, 20, 39, 40, 99, 100, 149, 150, 999, 1000, 9999, 10000, 99999):
            self.assertEqual(sum(int(a) <= amount <= int(b or 99999) for a, b in tiers), 1, amount)
            for marks in '0123':
                self.assertEqual(sum(m == marks and int(a) <= amount <= int(b) for m, a, b in lines), 1, amount)

    def test_fonts_have_every_character_and_follow_the_rules_of_the_game(self):
        for tier in damage_numbers.SETTINGS['tiers']:
            font = json.loads(self.pack[f'assets/damage_numbers/font/{tier["font"]}.json'])
            known = set()
            for provider in font['providers']:
                known |= set(provider.get('advances', ''.join(provider.get('chars', ''))))
                if provider['type'] == 'bitmap':
                    self.assertLessEqual(provider['ascent'], provider['height'])
                    self.assertIn('assets/damage_numbers/textures/' + provider['file'].partition(':')[2], self.pack)
            self.assertLessEqual({*'0123456789!', damage_numbers.CLOSER, damage_numbers.END}, known)
            for line in re.findall('[\ue100-\ue1ff][\ue200-\ue2ff]', self.source):
                self.assertLessEqual(set(line), known)

    def test_crit_levels(self):
        levels = self.files['data/damage_numbers/function/crit_color.mcfunction'].decode()
        for level, font, marks in (('0', 'white', 0), ('1', 'gold', 0), ('2', 'orange', 0), ('3', 'red', 0),
                                   ('4', 'red', 1), ('5', 'red', 2), ('6..', 'red', 3)):
            text = json.dumps({'font': font, 'marks': (damage_numbers.CLOSER + '!') * marks}, ensure_ascii=False)
            self.assertIn(f'matches {level} run data modify storage damage_numbers: number merge value {text}', levels)
            self.assertIn(f'matches {level} run scoreboard players set #marks damage_numbers {marks}', levels)

    def test_wrong_settings_are_explained(self):
        for tiers in ([{'from': 0, 'font': 'red', 'size': 1, 'marks': '!!!!'}],
                      [{'from': 9, 'font': 'red', 'size': 1}, {'from': 3, 'font': 'red', 'size': 1}]):
            with mock.patch.dict(damage_numbers.SETTINGS, tiers=tiers), self.assertRaisesRegex(ValueError, 'settings.json'):
                damage_numbers.datapack('1.21.11')


if __name__ == '__main__':
    unittest.main()

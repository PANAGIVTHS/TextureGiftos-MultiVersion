"""Tests for the weapon tooltips. Run: python -m unittest discover -s tests"""
import json
import re
import sys
import unittest
from pathlib import Path
from unittest import mock
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import tenryu
import tooltips
from addon import DATA_FORMATS
from build_pack import collect
from config import MODELS

ART = 'assets/tooltips/textures/gui/sprites/tooltip'


class TooltipTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.files = tooltips.datapack('1.21.11')
        cls.pack = collect('1.21.11')
        cls.functions = {path[len('data/tooltips/function/'):-len('.mcfunction')]: data.decode()
                         for path, data in cls.files.items() if path.endswith('.mcfunction')}

    def test_committed_zips_are_up_to_date(self):
        for version in DATA_FORMATS:
            target = tooltips.ADDON.zip_path(version)
            with ZipFile(target) as archive:
                self.assertTrue({n: archive.read(n) for n in archive.namelist()} == tooltips.datapack(version),
                                f'{target.name} is out of date. Run: python tools/tooltips.py')

    def test_everything_that_is_used_exists(self):
        for name in set(re.findall(r'function tooltips:([\w/]+)', '\n'.join(self.functions.values()))):
            self.assertIn(name, self.functions)
        for name in set(re.findall(r'"font": "(\w+:\w+)"', '\n'.join(self.functions.values()))):
            self.assertIn('assets/{}/font/{}.json'.format(*name.split(':')), self.pack)

    def test_macro_lines_are_marked(self):
        for name, source in self.functions.items():
            for line in source.splitlines():
                if '$(' in line and not line.startswith('#'):
                    self.assertTrue(line.startswith('$'), f'{name}: {line[:80]}')

    def test_every_weapon_has_one(self):
        own = {'swords/agsheath', 'swords/dragonslayer'}  # their own addons bring their tooltips
        self.assertEqual({spec['model'] for spec in tooltips.SETTINGS.values()}, {m['model'] for m in MODELS} - own)

    def test_art_fits_the_text(self):
        for key, spec in tooltips.SETTINGS.items():
            for part in ('background', 'frame'):
                scaling = json.loads(self.pack[f'{ART}/{key}_{part}.png.mcmeta'])['gui']['scaling']
                # Text starts 12 pixels from the edge; the name has 2 more below it
                width, height = tooltips.TOOLTIP_WIDTH + 24, 10 * (tooltips.LINES - tooltips.moved_up(spec)) + 34
                self.assertEqual((scaling['width'], scaling['height']), (width, height))
                # Minecraft makes the borders smaller if they are more than half of it
                self.assertLessEqual(max(scaling['border']['top'], scaling['border']['bottom']), height // 2)
                image = self.pack[f'{ART}/{key}_{part}.png']
                size = [int.from_bytes(image[i:i + 4], 'big') for i in (16, 20)]
                self.assertEqual((size[0], size[1] % height), (width, 0))

    def test_text_fits_its_frame(self):
        for key, (spec, _, items) in tooltips.weapons().items():
            for item in items:
                lines = tooltips.lore(key, spec, item)
                self.assertEqual(len(lines), tooltips.LINES - tooltips.moved_up(spec))
                for line in lines:
                    parts = line.get('extra', [])
                    if any(part.get('font') == 'tooltips:tooltip' for part in parts):
                        continue
                    total = sum(sum(1 << ord(c) - 0xE100 for c in part['text']) if part.get('font') == 'tenryu:tooltip'
                                else tenryu.text_width(part['text'], part['bold']) for part in parts)
                    self.assertLessEqual(total, tenryu.LONGEST_LINE, line)

    def test_finds_names_and_ids_and_gives_them_back(self):
        wanted, wrong = tooltips.tests('guts', ["Guts' Sword", "guts' sword"], 123003)
        self.assertIn('custom_name="Guts\' Sword"|custom_name="guts\' sword"', wanted[0])
        self.assertIn('custom_model_data={floats:[123003f]},!custom_name', wanted[1])
        self.assertIn('!custom_name="Guts\' Sword",!custom_name="guts\' sword"', wrong)
        check = self.functions['player']
        self.assertLess(check.index('tooltips:take/guts'), check.index('tooltips:give/guts'))

    def test_enders_wrath_is_worn_on_the_chest(self):
        for version in DATA_FORMATS:
            pack = collect(version)
            functions = {path: data.decode() for path, data in tooltips.datapack(version).items() if path.endswith('.mcfunction')}
            write = functions['data/tooltips/function/write/enders_wrath_ender_eye.mcfunction']
            self.assertIn('"item": "minecraft:netherite_chestplate"', write)
            self.assertIn('"slot": "chest", "asset_id": "tooltips:enders_wrath"', write)
            self.assertIn('assets/mcd/items/misc/enders_wrath.json', pack)
            layers = json.loads(pack['assets/tooltips/equipment/enders_wrath.json'])['layers']
            for layer in layers['humanoid']:
                name = layer['texture'].split(':')[1]
                self.assertIn(f'assets/tooltips/textures/entity/equipment/humanoid/{name}.png', pack)

    def test_worn_weapons_are_told_apart_and_turn_back(self):
        for line in self.functions['give/enders_wrath_ender_eye_worn'].splitlines()[:-1]:
            self.assertIn('netherite_chestplate[custom_data~{tooltips:{weapon:"enders_wrath"}},', line)
        take = self.functions['take/enders_wrath_ender_eye_worn']
        self.assertIn('"item": "minecraft:ender_eye"', take)
        self.assertIn('"!minecraft:equippable"', take)
        self.assertNotIn('set_item', self.functions['take/enders_wrath_ender_eye'] + self.functions['write/scanner_carrot_on_a_stick'])

    def test_too_long_texts_are_explained(self):
        for change in ({'lore': 'word ' * 60}, {'subtitle': 'W' * 40}, {'name': 'W' * 20}):
            with mock.patch.dict(tooltips.SETTINGS['guts'], change), self.assertRaisesRegex(ValueError, 'tooltips/settings.json'):
                tooltips.datapack('1.21.11')

    def test_removed_weapons_are_left_out(self):
        models = [m for m in MODELS if m['model'] != 'swords/guts']
        with mock.patch.object(tooltips, 'MODELS', models):
            self.assertNotIn('guts', '\n'.join(tooltips.datapack('1.21.11')))


if __name__ == '__main__':
    unittest.main()

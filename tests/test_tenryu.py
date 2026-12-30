"""Tests for the Tenryū's Shriek datapack. Run: python -m unittest discover -s tests"""
import json
import re
import sys
import unittest
from pathlib import Path
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import tenryu
from build_pack import collect
from config import ROOT


class TenryuTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.files = tenryu.datapack()
        cls.pack = collect(tenryu.VERSION)
        cls.functions = {path[len('data/tenryu/function/'):-len('.mcfunction')]: data.decode()
                         for path, data in cls.files.items() if path.endswith('.mcfunction')}

    def test_committed_datapack_is_up_to_date(self):
        target = ROOT / f'versions/{tenryu.VERSION}/Tenryu_Datapack_{tenryu.VERSION}.zip'
        with ZipFile(target) as archive:
            self.assertTrue({name: archive.read(name) for name in archive.namelist()} == self.files,
                            'Out of date. Run: python tools/build_pack.py')

    def test_everything_that_is_used_exists(self):
        source = '\n'.join(self.functions.values())
        for kind, pattern in (('function', r'function tenryu:([\w/]+)'), ('loot_table', r'loot tenryu:(\w+)'),
                              ('item_modifier', r'item modify .* tenryu:(\w+)'), ('predicate', r'predicate tenryu:(\w+)'),
                              ('advancement', r'only tenryu:(\w+)'), ('damage_type', r'damage .* tenryu:(\w+)')):
            used = set(re.findall(pattern, source))
            self.assertTrue(used, kind)
            for name in used:
                ending = 'mcfunction' if kind == 'function' else 'json'
                self.assertIn(f'data/tenryu/{kind}/{name}.{ending}', self.files)
        for objective in set(re.findall(r'tenryu\.(?:energy|recharge|charge|idle|lock|scream|id|hit|age)\b', source)):
            self.assertIn(f'objectives add {objective} ', self.functions['load'])

    def test_every_model_and_tooltip_is_in_the_pack(self):
        text = b'\n'.join(self.files.values()).decode()
        for model in set(re.findall(r'mcd:tenryu/(\w+)', text)):
            self.assertIn(f'assets/mcd/items/tenryu/{model}.json', self.pack)
        for style in set(re.findall(r'"mcd:(tenryu_\w+)"', text)):
            for part in ('background', 'frame'):
                self.assertIn(f'assets/mcd/textures/gui/sprites/tooltip/{style}_{part}.png', self.pack)

    def test_custom_ingredients_cannot_be_replaced(self):
        self.assertEqual(len(set(tenryu.BASE_ITEMS.values())), len(tenryu.BASE_ITEMS))
        keys = json.loads(self.files['data/tenryu/recipe/bare.json'])['key']
        self.assertEqual(keys['H'], tenryu.BASE_ITEMS['hilt'])
        self.assertNotIn('minecraft:mace', keys.values())
        for path, data in self.files.items():
            if '/recipe/' in path:
                recipe = json.loads(data)
                self.assertEqual(set(''.join(recipe['pattern'])) - {' '}, set(recipe['key']), path)

    def test_tooltip_text_fits_its_frame(self):
        for state, sword in tenryu.SETTINGS['swords'].items():
            lore = tenryu.sword_components(state)['minecraft:lore']
            self.assertEqual(len(lore), tenryu.TOOLTIP_LINES)
            for line in lore[1:]:
                parts = [part for part in line if part] if line else []
                width = sum(tenryu.text_width(p['text'], p['bold']) for p in parts if 'font' not in p)
                self.assertLessEqual(width, tenryu.TOOLTIP_WIDTH, sword['lore'])

    def test_other_versions_do_not_get_the_sword(self):
        self.assertFalse([path for path in collect('1.21.10') if 'tenryu' in path])


if __name__ == '__main__':
    unittest.main()

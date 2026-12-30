"""Tests for the Tenryū's Shriek datapack. Run: python -m unittest discover -s tests"""
import json
import re
import sys
import unittest
from pathlib import Path
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import tenryu
from addon import DATA_FORMATS
from build_pack import collect
from config import PACK_FORMATS, at_least


class TenryuTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.files = tenryu.datapack('1.21.11')
        cls.pack = collect('1.21.11')
        cls.functions = {path[len('data/tenryu/function/'):-len('.mcfunction')]: data.decode()
                         for path, data in cls.files.items() if path.endswith('.mcfunction')}

    def test_committed_zips_are_up_to_date(self):
        for version in DATA_FORMATS:
            target = tenryu.ADDON.zip_path(version)
            with ZipFile(target) as archive:
                self.assertTrue({name: archive.read(name) for name in archive.namelist()} == tenryu.datapack(version),
                                f'{target.name} is out of date. Run: python tools/tenryu.py')

    def test_every_new_version_is_supported(self):
        self.assertEqual(list(DATA_FORMATS), [v for v in PACK_FORMATS if at_least(v, '1.21.9')])

    def test_loot_keys_of_new_versions(self):
        old, new = (json.loads(tenryu.datapack(v)['data/tenryu/item_modifier/drawn.json']) for v in ('26.2', '26.3'))
        self.assertEqual([part['function'] for part in old['functions']], [part['type'] for part in new['functions']])
        self.assertEqual(old['functions'][0]['components'], new['functions'][0]['components'])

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
        for model in set(re.findall(r'"minecraft:item_model": ?"tenryu:(\w+)"', text)):
            self.assertIn(f'assets/tenryu/items/{model}.json', self.pack)
        for style in set(re.findall(r'"minecraft:tooltip_style": "tenryu:(\w+)"', text)):
            for part in ('background', 'frame'):
                self.assertIn(f'assets/tenryu/textures/gui/sprites/tooltip/{style}_{part}.png', self.pack)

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
            lore = tenryu.sword_components(state, '26.4')['minecraft:lore']
            self.assertEqual(len(lore), tenryu.TOOLTIP_LINES)
            for line in lore[1:]:
                parts = [part for part in line if part]
                width = sum(sum(1 << ord(c) - 0xE100 for c in p['text']) if 'font' in p
                            else tenryu.text_width(p['text'], p['bold']) for p in parts)
                self.assertLessEqual(width, tenryu.LONGEST_LINE, sword['lore'])

    def test_normal_pack_has_the_looks_but_not_the_datapack(self):
        self.assertIn('assets/tenryu/models/item/drawn.json', self.pack)
        self.assertFalse([path for path in self.pack if path.startswith('data/')])
        self.assertFalse([path for path in collect('1.21.8') if 'tenryu' in path])


if __name__ == '__main__':
    unittest.main()

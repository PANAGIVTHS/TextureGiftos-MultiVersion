"""Tests for the health bars datapack. Run: python -m unittest discover -s tests"""
import json
import re
import sys
import unittest
from pathlib import Path
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import health_bars
from addon import DATA_FORMATS
from build_pack import collect


class HealthBarTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.files = health_bars.datapack('1.21.11')
        cls.pack = collect('1.21.11')
        cls.source = '\n'.join(data.decode() for path, data in cls.files.items() if path.endswith('.mcfunction'))

    def test_committed_zips_are_up_to_date(self):
        for version in DATA_FORMATS:
            target = health_bars.ADDON.zip_path(version)
            with ZipFile(target) as archive:
                self.assertTrue({n: archive.read(n) for n in archive.namelist()} == health_bars.datapack(version),
                                f'{target.name} is out of date. Run: python tools/health_bars.py')

    def test_every_function_exists(self):
        used = set(re.findall(r'function health_bars:([\w/]+)', self.source))
        self.assertIn('write', used)
        for name in used:
            self.assertIn(f'data/health_bars/function/{name}.mcfunction', self.files)

    def test_json_files_can_be_read(self):
        for path, data in self.files.items():
            if path.endswith('.json'):
                json.loads(data)

    def test_font_has_every_piece(self):
        font = json.loads(self.pack['assets/health_bars/font/bar.json'])
        known = set()
        for provider in font['providers']:
            known |= set(provider.get('advances', ''.join(provider.get('chars', ''))))
            if provider['type'] == 'bitmap':
                self.assertLessEqual(provider['ascent'], provider['height'])
                self.assertIn('assets/health_bars/textures/' + provider['file'].partition(':')[2], self.pack)
        pieces = json.loads(re.search(r'pieces set value (.*)', self.source)[1])
        for part in pieces.values():
            self.assertEqual(len(part), health_bars.LENGTH + 1)
            self.assertLessEqual(set(''.join(part)), known)
        self.assertLessEqual(set(health_bars.LEFT + health_bars.RIGHT), known)


if __name__ == '__main__':
    unittest.main()

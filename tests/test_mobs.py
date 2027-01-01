"""Tests for the mobs. Run: python -m unittest discover -s tests"""
import json
import re
import sys
import unittest
from pathlib import Path
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import mobs
from bbmodel import Blockbench
from build_pack import collect


class MobTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.files = mobs.datapack('26.4.1')
        cls.pack = collect('26.4.1')
        cls.source = '\n'.join(data.decode() for path, data in cls.files.items() if path.endswith('.mcfunction'))
        cls.troll = Blockbench(mobs.MODELS / 'troll.bbmodel')

    def test_committed_zips_are_up_to_date(self):
        for version in mobs.ADDON.versions:
            target = mobs.ADDON.zip_path(version)
            with ZipFile(target) as archive:
                self.assertTrue({n: archive.read(n) for n in archive.namelist()} == mobs.datapack(version),
                                f'{target.name} is out of date. Run: python tools/mobs.py')

    def test_every_function_exists(self):
        used = set(re.findall(r'function mobs:([\w/]+)(?![\w/$])', self.source)) - {'troll/anim/'}
        self.assertIn('troll/smash_hit', used)  # only the timeline in the Blockbench file calls it
        for name in used:
            self.assertIn(f'data/mobs/function/{name}.mcfunction', self.files)

    def test_every_look_is_in_the_pack(self):
        used = set(re.findall(r'"minecraft:item_model"(?::| set value )"mobs:([\w/]+)"', self.source))
        self.assertTrue({f'troll/{part}' for part in self.troll.parts} <= used)
        for name in used:
            self.assertIn(f'assets/mobs/items/{name}.json', self.pack)
        for texture in re.findall(r'(?:texture|cape):"mobs:([\w/]+)"', self.source):
            self.assertIn(f'assets/mobs/textures/{texture}.png', self.pack)

    def test_json_files_can_be_read(self):
        for path, data in self.files.items():
            if path.endswith('.json'):
                json.loads(data)

    def test_loops_end_where_they_begin(self):
        for name in mobs.GAITS:
            for part in self.troll.parts:
                start, end = (self.troll.pose(name, part, time, 3) for time in (0, self.troll.ticks(name) / 20))
                for a, b in zip((*start[0], *start[1]), (*end[0], *end[1])):
                    self.assertAlmostEqual(a, b, places=4, msg=f'{name}: {part}')

    def test_older_versions_do_not_have_them(self):
        self.assertFalse(any('assets/mobs/' in path for path in collect('1.21.11')))


if __name__ == '__main__':
    unittest.main()

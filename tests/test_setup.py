"""Tests for the setup script. Run: python -m unittest discover -s tests"""
import contextlib
import gzip
import io
import struct
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import setup
from config import ROOT


def nbt(value):
    if isinstance(value, dict):
        return 10, b''.join(bytes([kind]) + nbt(name)[1] + data
                            for name, (kind, data) in ((n, nbt(v)) for n, v in value.items())) + b'\0'
    if isinstance(value, list):
        return 9, struct.pack('>bi', 3, len(value)) + b''.join(struct.pack('>i', v) for v in value)
    if isinstance(value, int):
        return 4, struct.pack('>q', value)
    data = value.encode()
    return 8, struct.pack('>H', len(data)) + data


class SetupTests(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.game = Path(folder.name) / 'my minecraft'
        self.world = self.add_world('saves/New World', 'Σπίτι', '1.21.11')

    def add_world(self, folder, name, version):
        world = self.game / folder
        world.mkdir(parents=True)
        level = {'Data': {'Time': 5, 'spawn': [1, 2, 3], 'LevelName': name, 'Version': {'Id': 1, 'Name': version}}}
        (world / 'level.dat').write_bytes(gzip.compress(b'\x0a\0\0' + nbt(level)[1]))
        return world

    def run_setup(self, *args, answers=()):
        out = io.TextIOWrapper(io.BytesIO(), encoding='utf-8')
        with contextlib.redirect_stdout(out), contextlib.redirect_stderr(out), \
                mock.patch('builtins.input', side_effect=answers):
            code = setup.main([str(a) for a in args])
        out.seek(0)
        return code, out.read()

    def files(self):
        return {p.relative_to(self.game).as_posix(): p.read_bytes() for p in self.game.rglob('*') if p.is_file()}

    def test_installs_everything(self):
        (self.game / 'options.txt').write_text(
            'fov:0.5\nresourcePacks:["vanilla","file/TextureGiftos_1.20.1.zip","file/Other.zip"]\nlang:el_gr\n')
        old = self.world / 'datapacks/Tenryu_Datapack_1.21.9.zip'
        old.parent.mkdir()
        old.write_bytes(b'old')
        (old.parent / 'mine.zip').write_bytes(b'mine')
        for _ in range(2):  # running it again changes nothing
            code, out = self.run_setup(self.game, 'new world')
            self.assertEqual(code, 0, out)
            files = self.files()
            self.assertEqual(files['resourcepacks/TextureGiftos_1.21.11.zip'],
                             (ROOT / 'versions/1.21.11/TextureGiftos_1.21.11.zip').read_bytes())
            self.assertEqual(files['saves/New World/datapacks/Tenryu_Datapack_1.21.11.zip'],
                             (ROOT / 'addons/tenryu/versions/1.21.11/Tenryu_Datapack_1.21.11.zip').read_bytes())
            self.assertEqual(files['saves/New World/datapacks/Damage_Numbers_Datapack_1.21.11.zip'],
                             (ROOT / 'addons/damage_numbers/versions/1.21.11/Damage_Numbers_Datapack_1.21.11.zip').read_bytes())
            self.assertEqual(files['options.txt'].decode().splitlines(), [
                'fov:0.5', 'resourcePacks:["vanilla","file/Other.zip","file/TextureGiftos_1.21.11.zip"]', 'lang:el_gr'])
            self.assertIn('saves/New World/datapacks/Health_Bars_Datapack_1.21.11.zip', files)
            self.assertIn('saves/New World/datapacks/Runes_Datapack_1.21.11.zip', files)
            self.assertEqual(len(files), 10)  # level.dat and mine.zip are still there, the old datapack is not
            self.assertEqual(files['saves/New World/datapacks/mine.zip'], b'mine')

    def test_asks_and_finds_the_world_by_its_shown_name(self):
        code, out = self.run_setup(answers=[f'"{self.game}"', 'Σπίτι', ''])
        self.assertEqual(code, 0, out)
        self.assertTrue((self.world / 'datapacks/Tenryu_Datapack_1.21.11.zip').is_file())
        self.assertIn('Options > Resource Packs', out)

    def test_chosen_addons(self):
        def installed():
            return sorted(p.name.split('_Datapack')[0] for p in (self.world / 'datapacks').glob('*.zip'))
        for chosen, expected in (('all', ['Damage_Numbers', 'Dragonslayer', 'Health_Bars', 'Runes', 'Tenryu',
                                          'Weapon_Tooltips']),
                                 ('dragonslayer', ['Dragonslayer', 'Runes', 'Tenryu']), ('runes', ['Runes', 'Tenryu']), ('health_bars, Tenryu',
                                 ['Health_Bars', 'Tenryu']), ('none', [])):
            code, out = self.run_setup(self.game, 'New World', '--addons', chosen)
            self.assertEqual((code, installed()), (0, expected), out)
        self.assertEqual(self.run_setup(answers=[self.game.as_posix(), 'New World', 'damage numbers'])[0], 0)
        self.assertEqual(installed(), ['Damage_Numbers'])
        code, out = self.run_setup(self.game, 'New World', '--addons', 'nope')
        self.assertEqual((code, installed()), (1, ['Damage_Numbers']))
        self.assertIn('health_bars', out)

    def test_check_changes_nothing(self):
        before = self.files()
        self.assertEqual(self.run_setup(self.game, 'New World', '--check')[0], 0)
        self.assertEqual(self.files(), before)

    def test_server_gets_only_the_datapack(self):
        self.game = self.game.parent / 'server'
        world = self.add_world('world', 'world', '26.4.1')
        (self.game / 'server.properties').touch()
        code, out = self.run_setup(self.game, 'world')
        self.assertEqual(code, 0, out)
        self.assertTrue((world / 'datapacks/Tenryu_Datapack_26.4.1.zip').is_file())
        self.assertFalse((self.game / 'resourcepacks').exists())

    def test_old_world_gets_only_the_resource_pack(self):
        world = self.add_world('saves/Old', 'Old', '1.20.1')
        code, out = self.run_setup(self.game, 'Old')
        self.assertEqual(code, 0, out)
        self.assertTrue((self.game / 'resourcepacks/TextureGiftos_1.20.1.zip').is_file())
        self.assertFalse((world / 'datapacks').exists())

    def test_mistakes_are_explained_and_change_nothing(self):
        self.add_world('saves/Snapshot', 'Snapshot', '27w01a')
        self.add_world('saves/Copy', 'Σπίτι', '1.21.11')
        before = self.files()
        for args, message in (((self.game / 'nope', 'x'), 'does not exist'), ((self.game, 'Nope'), 'New World'),
                              ((self.game, 'Snapshot'), '--version'), ((self.game, 'Σπίτι'), 'Several worlds'),
                              ((self.game / 'saves/Copy', 'x'), 'no worlds')):
            code, out = self.run_setup(*args)
            self.assertEqual(code, 1)
            self.assertIn(message, out)
        self.assertEqual(self.files(), before)


if __name__ == '__main__':
    unittest.main()

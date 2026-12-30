"""Tests for tools/weapons.py, run on a copy of the project."""
import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
PNG = (ROOT / 'assets/mcd/textures/item/swords/chain.png').read_bytes()


class WeaponToolTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name, 'repo')
        for name in ('addons', 'assets', 'tools'):
            shutil.copytree(ROOT / name, self.root / name, ignore=shutil.ignore_patterns('__pycache__'))
        for name in ('pack.json', 'pack.png'):
            shutil.copy(ROOT / name, self.root / name)
        self.export = Path(temp.name, 'my export')
        self.export.mkdir()

    def files(self):
        return {p.relative_to(self.root): p.read_bytes() for p in self.root.rglob('*')
                if p.is_file() and '__pycache__' not in p.parts}

    def run_tool(self, *args, ok=True):
        done = subprocess.run([sys.executable, str(self.root / 'tools/weapons.py'), *map(str, args)],
                              capture_output=True, text=True, encoding='utf-8')
        self.assertEqual(done.returncode == 0, ok, done.stdout + done.stderr)
        return done.stdout + done.stderr

    def config(self):
        return {m['model']: m for m in json.loads((self.root / 'pack.json').read_text('utf-8'))['models']}

    def write_model(self, textures, to=(16, 16, 16), name='Big Sword.json'):
        face = {'uv': [0, 0, 16, 16], 'texture': '#0'}
        path = self.export / name
        path.write_text(json.dumps({'textures': textures, 'elements': [
            {'from': [0, 0, 0], 'to': list(to), 'faces': {'north': face}}]}))
        return path

    def test_config_format_is_stable(self):
        before = (self.root / 'pack.json').read_bytes()
        self.run_tool('assign', 'guts', '--item', 'mace', '--no-build')
        self.run_tool('unassign', 'guts', '--item', 'mace', '--no-build')
        self.assertEqual((self.root / 'pack.json').read_bytes(), before)

    def test_add_then_remove(self):
        before = self.files()
        (self.export / 'Blade.png').write_bytes(PNG)
        (self.export / 'Blade.png.mcmeta').write_text('{"animation": {}}')
        (self.export / 'Blade_e.png').write_bytes(PNG)
        model = self.write_model({'0': 'Blade', '1': {'sprite': 'Blade'}, 'particle': 'block/stone'})
        self.run_tool('add', model, '--name', 'Big Sword', '--item', 'Netherite Sword', '--no-build')
        self.assertEqual(self.config()['swords/big_sword'],
                         {'model': 'swords/big_sword', 'names': ['Big Sword'], 'items': {'netherite_sword': 123005}})
        saved = json.loads((self.root / 'assets/mcd/models/item/swords/big_sword.json').read_text())
        self.assertEqual(saved['textures'], {'0': 'mcd:item/swords/blade', '1': {'sprite': 'mcd:item/swords/blade'}, 'particle': 'block/stone'})
        self.assertTrue((self.root / 'assets/mcd/textures/item/swords/blade.png.mcmeta').exists())
        self.assertTrue((self.root / 'assets/mcd/textures/item/swords/blade_e.png').exists())
        self.run_tool('remove', 'big sword', '--no-build')
        self.assertEqual(self.files(), before)

    def test_assign_vanilla_and_modded_items(self):
        self.run_tool('assign', "Guts' Sword", '--item', 'crossbow', '--item', 'soulsweapons:guts_sword', '--no-build')
        self.assertEqual(self.config()['swords/guts']['items'],
                         {'netherite_sword': 123003, 'crossbow': 123003, 'soulsweapons:guts_sword': 123003})

    def test_mod_file_keeps_the_normal_look(self):
        own = {'model': {'type': 'minecraft:model', 'model': 'mymod:item/blade_held'}, 'hand_animation_on_swap': False}
        jar = self.export / 'mod.jar'
        with ZipFile(jar, 'w') as archive:
            archive.writestr('assets/mymod/items/blade.json', json.dumps(own))
        before = self.files()
        self.run_tool('assign', 'guts', '--item', 'mymod:blade', '--mod-file', jar)
        with ZipFile(self.root / 'versions/1.21.4/TextureGiftos_1.21.4.zip') as archive:
            doc = json.loads(archive.read('assets/mymod/items/blade.json'))
        self.assertEqual(doc['model']['fallback'], own['model'])
        self.assertIs(doc['hand_animation_on_swap'], False)
        with ZipFile(jar, 'w') as archive:  # an update that no longer has a definition
            archive.writestr('assets/mymod/models/item/blade.json', '{}')
        self.run_tool('assign', 'aatrox', '--item', 'mymod:blade', '--mod-file', jar, '--no-build')
        self.assertNotIn('mod_definitions', (self.root / 'pack.json').read_text('utf-8'))
        self.run_tool('unassign', 'aatrox', '--item', 'mymod:blade', '--no-build')
        self.run_tool('unassign', 'guts', '--item', 'mymod:blade', '--no-build')
        self.assertEqual((self.root / 'pack.json').read_bytes(), before[Path('pack.json')])
        self.assertIn('does not contain', self.run_tool(
            'assign', 'guts', '--item', 'other:blade', '--mod-file', jar, ok=False))

    def test_works_with_another_name_and_namespace(self):
        shutil.move(self.root / 'assets/mcd', self.root / 'assets/other')
        for model in (self.root / 'assets/other/models').rglob('*.json'):
            model.write_text(model.read_text('utf-8').replace('mcd:', 'other:'), 'utf-8')
        config = self.root / 'pack.json'
        config.write_text(config.read_text('utf-8').replace('"mcd"', '"other"').replace('TextureGiftos', 'My Pack'), 'utf-8')
        (self.export / 'blade.png').write_bytes(PNG)
        self.run_tool('add', self.write_model({'0': 'blade'}), '--name', 'X', '--item', 'diamond_axe')
        self.assertIn('axes/big_sword', self.config())
        with ZipFile(self.root / 'versions/26.4.1/My Pack_26.4.1.zip') as archive:
            for name in archive.namelist():
                self.assertNotIn('mcd', name)
                if name.endswith(('.json', '.properties', '.mcmeta')):
                    self.assertNotIn(b'mcd:', archive.read(name))

    def test_rebuilds_packs(self):
        self.run_tool('assign', 'aatrox', '--item', 'mace')
        self.assertEqual(len(list((self.root / 'versions').glob('*/TextureGiftos_*.zip'))),
                         len(json.loads((self.root / 'pack.json').read_text('utf-8'))['versions']))

    def test_mistakes_change_nothing(self):
        before = self.files()
        missing = self.write_model({'0': 'nope'}, name='missing.json')
        huge = self.write_model({'0': 'block/stone'}, to=(16, 48, 16), name='huge.json')
        good = self.write_model({'0': 'block/stone'}, name='good.json')
        project = self.export / 'thing.bbmodel'
        project.write_text('{}')
        item = ('--item', 'netherite_sword')
        for expected, args in (
            ('Cannot find the texture nope', ('add', missing, '--name', 'X', *item)),
            ('outside -16..32', ('add', huge, '--name', 'X', *item)),
            ('is used by', ('add', good, '--name', 'aatrox', *item)),
            ('already shows', ('add', good, '--name', 'X', *item, '--id', '123002')),
            ('Blockbench project', ('add', project, '--name', 'X', *item)),
            ('Cannot read', ('add', self.export / 'no.json', '--name', 'X', *item)),
            ('Did you mean netherite_sword', ('assign', 'guts', '--item', 'netherit_sword')),
            ('No model called', ('assign', 'gutz', *item)),
            ('already on', ('assign', 'guts', *item)),
            ('is not on', ('unassign', 'guts', '--item', 'bow')),
            ('last item', ('unassign', 'guts', *item)),
        ):
            with self.subTest(expected=expected):
                output = self.run_tool(*args, ok=False)
                self.assertIn('Nothing was changed', output)
                self.assertIn(expected, output)
                self.assertEqual(self.files(), before)


if __name__ == '__main__':
    unittest.main()

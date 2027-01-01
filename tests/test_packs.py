"""Tests for the generated packs. Run: python -m unittest discover -s tests"""
import json
import re
import subprocess
import sys
import tempfile
import unittest
from functools import lru_cache
from pathlib import Path
from zipfile import ZipFile

TOOLS = Path(__file__).resolve().parents[1] / 'tools'
sys.path.insert(0, str(TOOLS))
from build_pack import collect, parse_weapons
from config import (MODELS, NAME, PACK_FORMATS, ROOT, at_least, cit_pattern, cit_pattern_except_exact, frames_of,
                    name_variants, path_for)
from validate import find_errors

CIT = 'assets/minecraft/optifine/cit/texturegiftos/'
MODDED = 'soulsweapons:guts_sword'


@lru_cache(None)
def pack(version, weapons=()):
    return collect(version, weapons)


def load(files, path):
    return json.loads(files[path])


def modern_pick(definition, code=None, name=None, drawn=None):
    """Resolve a range_dispatch + name select definition like the game does. `drawn` is how far a bow is: 0 to 1."""
    node = definition['model']
    chosen = node['fallback']
    for entry in node['entries']:
        if code is not None and code >= entry['threshold']:
            chosen = entry['model']
    if chosen.get('property') == 'minecraft:component':
        chosen = next((c['model'] for c in chosen['cases'] if name in c['when']), chosen['fallback'])
    if chosen.get('property') == 'minecraft:using_item' and 'mcd:' in json.dumps(chosen):
        draw = chosen['on_true']
        chosen = chosen['on_false'] if drawn is None else draw['fallback'] if drawn < draw['entries'][0]['threshold'] \
            else [e['model'] for e in draw['entries'] if drawn >= e['threshold']][-1]
    return chosen.get('model', 'vanilla')


def legacy_pick(model, item, **state):
    """Last matching override wins."""
    chosen = f'minecraft:item/{item}'
    for override in model['overrides']:
        if all(state.get(k, 0) >= v for k, v in override['predicate'].items()):
            chosen = override['model']
    return chosen


class PackTests(unittest.TestCase):
    def test_committed_zips_are_up_to_date(self):
        for version in PACK_FORMATS:
            with self.subTest(version=version):
                target = ROOT / 'versions' / version / f'{NAME}_{version}.zip'
                self.assertTrue(target.exists(), 'Run: python tools/build_pack.py')
                with ZipFile(target) as archive:
                    actual = {name: archive.read(name) for name in archive.namelist()}
                self.assertTrue(actual == pack(version), 'Out of date. Run: python tools/build_pack.py')

    def test_every_id_and_name_selects_its_model(self):
        for version in PACK_FORMATS:
            files = pack(version)
            for model in MODELS:
                want = f'mcd:item/{path_for(model, version)}'
                for item, code in model['items'].items():
                    with self.subTest(version=version, item=item, model=want):
                        if not at_least(version, '1.21.4'):
                            doc = load(files, f'assets/minecraft/models/item/{item}.json')
                            self.assertEqual(legacy_pick(doc, item, custom_model_data=code), want)
                            self.assertEqual(legacy_pick(doc, item, custom_model_data=999999), f'minecraft:item/{item}')
                            continue
                        doc = load(files, f'assets/minecraft/items/{item}.json')
                        self.assertEqual(modern_pick(doc, code), want)
                        self.assertNotIn('mcd:', modern_pick(doc))
                        self.assertNotIn('mcd:', modern_pick(doc, 999999))
                        if at_least(version, '1.21.5'):
                            for name in model['names']:
                                self.assertEqual(modern_pick(doc, name=name), want)
                        else:
                            self.assertNotIn('minecraft:component', json.dumps(doc))

    def test_legacy_bow_keeps_vanilla_pull_stages(self):
        doc = load(pack('1.20.1'), 'assets/minecraft/models/item/bow.json')
        self.assertEqual(legacy_pick(doc, 'bow', pulling=1), 'minecraft:item/bow_pulling_0')
        self.assertEqual(legacy_pick(doc, 'bow', pulling=1, pull=1), 'minecraft:item/bow_pulling_2')
        self.assertEqual(legacy_pick(doc, 'bow', pulling=1, pull=1, custom_model_data=123201), 'mcd:item/bows/varus')
        self.assertEqual(legacy_pick(doc, 'bow', pulling=1, pull=.7, custom_model_data=5e6), 'minecraft:item/bow_pulling_1')

    def test_varus_is_drawn_with_its_own_models(self):
        model = next(m for m in MODELS if 'Varus' in m['names'])
        frames = [f'mcd:item/{path}' for path in frames_of(model)]
        for version in ('1.21.6', '26.4.1'):
            files = pack(version)
            doc = load(files, 'assets/minecraft/items/bow.json')
            for picked in ({'name': 'Varus'}, {'code': 123201}):
                self.assertEqual([modern_pick(doc, drawn=i / 20, **picked) for i in range(21)], frames)
            self.assertEqual(modern_pick(doc, name='Old Varus', drawn=1), 'mcd:item/bows/varus')
            for frame in frames:
                self.assertIn(f'assets/mcd/models/{frame.removeprefix("mcd:")}.json', files)
            # In the offhand it hangs on the back, until it is drawn
            hands = [load(files, f'assets/mcd/models/{path.removeprefix("mcd:")}.json')['display']
                     for path in ('mcd:item/bows/varus_dusk', frames[-1])]
            self.assertEqual(['thirdperson_lefthand' in display for display in hands], [True, False])
        self.assertFalse([path for path in pack('1.21.5') if 'varus_dusk' in path and path.endswith('.json')])

    def test_oversized_icons_only_where_supported(self):
        for version in PACK_FORMATS:
            for path, data in pack(version).items():
                if '/items/' in path:
                    with self.subTest(version=version, path=path):
                        self.assertEqual(json.loads(data).get('oversized_in_gui', False), at_least(version, '1.21.6'))

    def test_cit_rules_use_the_right_key_and_are_ascii(self):
        for version in PACK_FORMATS:
            rules = [data.decode('ascii') for path, data in pack(version).items() if path.startswith(CIT)]
            key = r'components.minecraft\:custom_name=' if at_least(version, '1.20.5') else 'nbt.display.Name='
            self.assertEqual(len(rules), sum(len(m['names']) * (2 if m.get('cit_items') else 1) for m in MODELS))
            self.assertTrue(all(key in rule for rule in rules), version)

    def test_name_spellings(self):
        for typed in ('Tenryū’s Shriek', "Tenryu's Shriek", "tenryu's shriek"):
            self.assertIn(typed, name_variants('Tenryū’s Shriek'))
        self.assertEqual(cit_pattern('Tenryū’s Shriek'), 'ipattern:*Tenry??s Shriek*')
        self.assertEqual(cit_pattern('Σπαθί'), r'ipattern:*\u03a3\u03c0\u03b1\u03b8\u03af*')
        longer = re.compile(cit_pattern_except_exact('Sword', ['Sword', 'Dragon Sword'])[7:], re.IGNORECASE)
        self.assertIsNone(longer.fullmatch('Dragon Sword'))
        self.assertTrue(longer.fullmatch('Big Sword'))

    def test_cit_leaves_exact_names_to_the_game(self):
        for model in MODELS:
            for name in model['names']:
                pattern = re.compile(cit_pattern_except_exact(name, [name]).removeprefix('iregex:'), re.IGNORECASE)
                for spelling in name_variants(name):
                    self.assertIsNone(pattern.fullmatch(spelling))
                    self.assertTrue(pattern.fullmatch(f'my {spelling} 2'))
                self.assertIsNone(pattern.fullmatch('Bob'))

    def test_glow_textures_follow_their_base_texture(self):
        folder = 'assets/mcd/textures/'
        for version in ('1.20.1', '26.4.1'):
            files = pack(version)
            self.assertIn(b'suffix.emissive=_e', files['assets/minecraft/optifine/emissive.properties'])
            used = {t.removeprefix('mcd:') for p, d in files.items() if p.startswith('assets/mcd/models/')
                    for t in json.loads(d).get('textures', {}).values()}
            glowing = [t for t in used if f'{folder}{t}_e.png' in files]
            self.assertEqual(len(glowing), 3, version)
            for texture in glowing:
                self.assertEqual(files.get(f'{folder}{texture}.png.mcmeta'), files.get(f'{folder}{texture}_e.png.mcmeta'))

    def test_modded_weapon(self):
        self.assertEqual(parse_weapons([MODDED, MODDED]), [MODDED])
        for bad in ('guts_sword', 'Mod:Sword', 'minecraft:bow'):
            with self.assertRaises(ValueError):
                parse_weapons([bad])
        for version in ('1.20.1', '1.21.3', '1.21.4', '1.21.5', '26.4.1'):
            with self.subTest(version=version):
                base, files = pack(version), pack(version, (MODDED,))
                self.assertTrue(all(files[path] == data for path, data in base.items()))
                rules = [files[p].decode() for p in files.keys() - base.keys() if p.endswith('.properties')]
                self.assertTrue(any('custom/swords/dragonslayer' in r and 'Dragonslayer' in r for r in rules))
                if at_least(version, '1.21.4'):
                    doc = load(files, 'assets/soulsweapons/items/guts_sword.json')
                    self.assertEqual(modern_pick(doc, 123004), 'mcd:item/swords/dragonslayer')
                    self.assertEqual(modern_pick(doc), 'soulsweapons:item/guts_sword')
                else:
                    self.assertTrue(any('=123004' in r for r in rules))


class ValidatorTests(unittest.TestCase):
    def broken(self, version, edit):
        path = 'assets/mcd/models/item/swords/guts.json'
        files = dict(pack(version))
        doc = json.loads(files[path])
        edit(doc)
        files[path] = json.dumps(doc).encode()
        return ' '.join(find_errors(files, version))

    def test_rejects_models_the_game_would_refuse(self):
        def rotate(angle):
            return lambda doc: doc['elements'][0].update(rotation={'angle': angle, 'axis': 'y', 'origin': [8, 8, 8]})
        self.assertIn('not allowed', self.broken('1.21.5', rotate(10)))
        self.assertEqual('', self.broken('1.21.6', rotate(10)))
        self.assertIn('not allowed', self.broken('1.21.10', rotate(90)))
        self.assertEqual('', self.broken('1.21.11', rotate(90)))
        self.assertIn('outside', self.broken('26.4', lambda d: d['elements'][0].update(to=[8, 40, 8])))
        self.assertIn('mixes', self.broken('26.4', lambda d: d['textures'].update(x='mcd:item/swords/chain')))

    def test_rejects_textures_that_disable_mipmaps(self):
        files = dict(pack('1.20.1'))
        path = 'assets/mcd/textures/item/misc/scanner.png'
        files[path] = files[path][:16] + (443).to_bytes(4, 'big') + files[path][20:]
        self.assertIn('multiples of 16', ' '.join(find_errors(files, '1.20.1')))


class CommandTests(unittest.TestCase):
    def run_tool(self, script, *args):
        return subprocess.run([sys.executable, str(TOOLS / script), *args], capture_output=True, text=True)

    def test_commands(self):
        with tempfile.TemporaryDirectory() as tmp:
            done = self.run_tool('build_pack.py', '--version', '26.4.1', '--output-dir', tmp)
            self.assertEqual(done.returncode, 0, done.stderr)
            self.assertTrue(Path(tmp, '26.4.1', f'{NAME}_26.4.1.zip').exists())
            done = self.run_tool('build_pack.py', '--version', '1.21.4', '--weapon', MODDED, '--like', 'bow',
                                 '--output-dir', tmp)
            self.assertEqual(done.returncode, 0, done.stderr)
            with ZipFile(Path(tmp, '1.21.4', f'{NAME}_Custom_1.21.4.zip')) as archive:
                doc = json.loads(archive.read('assets/soulsweapons/items/guts_sword.json'))
            self.assertEqual(modern_pick(doc, 123201), 'mcd:item/bows/varus')
        self.assertNotEqual(self.run_tool('build_pack.py', '--version', '9.9').returncode, 0)


if __name__ == '__main__':
    unittest.main()

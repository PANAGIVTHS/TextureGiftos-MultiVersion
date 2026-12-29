"""Tests for tools/convert.py, on small made-up models."""
import json
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
from convert import convert

MODEL = 'assets/mcd/models/item/swords/a.json'
IMAGE = 'assets/mcd/textures/item/swords/a.png'


def run(doc, version, **extra):
    """Convert one model. Returns (converted model, all files)."""
    files = {MODEL: json.dumps(doc).encode(), **{k: v for k, v in extra.get('files', {}).items()}}
    before = dict(files)
    out = convert(files, version)
    assert files == before, 'convert() changed its input'
    return json.loads(out[MODEL]), out


def box(**face):
    return {'from': [0, 0, 0], 'to': [16, 16, 16], 'faces': {'up': {'texture': '#0', **face}}}


class ConvertTests(unittest.TestCase):
    def test_shade(self):
        doc = {'textures': {'0': 'block/stone'}, 'elements': [{**box(), 'shade': False}, {**box(), 'shade': True}]}
        new, _ = run(doc, '26.3')
        self.assertEqual(new['elements'], [{**box(), 'shade_direction_override': 'up'}, box()])
        old, _ = run(new, '26.2')
        self.assertEqual(old['elements'], [{**box(), 'shade': False}, box()])
        with self.assertRaisesRegex(ValueError, 'needs 26.3'):
            run({'elements': [{'shade_direction_override': 'north'}]}, '26.2')

    def test_texture_objects(self):
        sprite = {'sprite': 'mcd:item/swords/a'}
        self.assertEqual(run({'textures': {'0': sprite}}, '1.21.11')[0]['textures'], {'0': 'mcd:item/swords/a'})
        self.assertEqual(run({'textures': {'0': sprite}}, '26.1')[0]['textures'], {'0': sprite})
        with self.assertRaisesRegex(ValueError, 'force_translucent'):
            run({'textures': {'0': {**sprite, 'force_translucent': True}}}, '1.21.11')

    def test_uvs_are_clamped(self):
        doc = {'textures': {'0': 'block/stone'}, 'elements': [box(uv=[-1, 0, 16, 16.3])]}
        self.assertEqual(run(doc, '1.20.1')[0]['elements'][0]['faces']['up']['uv'], [0, 0, 16, 16])

    def test_only_missing_parents_are_dropped(self):
        doc = {'parent': 'mcd:item/base', 'textures': {'0': 'block/stone'}, 'elements': [box()]}
        self.assertNotIn('parent', run(doc, '26.3')[0])
        base = {'assets/mcd/models/item/base.json': b'{"textures": {"1": "block/dirt"}}'}
        self.assertEqual(run(doc, '26.3', files=base)[0], doc)
        vanilla = {**doc, 'parent': 'item/handheld'}
        self.assertEqual(run(vanilla, '26.3')[0], vanilla)

    def test_only_untextured_faces_are_dropped(self):
        doc = {'textures': {'0': '#1', '1': 'block/stone', '2': '#2'}, 'elements': [
            {**box(), 'faces': {'up': {'texture': '#0'}, 'down': {'texture': '#missing'}, 'east': {'texture': '#2'}}}]}
        self.assertEqual(run(doc, '1.20.1')[0]['elements'], [box()])
        inherited = {**doc, 'parent': 'block/block'}  # vanilla may define it
        self.assertEqual(run(inherited, '1.20.1')[0], inherited)

    def test_glow_without_mods(self):
        doc = {'textures': {'0': 'mcd:item/swords/a', '1': 'block/stone'}, 'elements': [box(uv=[0, 0, 8, 8]), {
            **box(), 'faces': {'up': {'texture': '#1'}}}]}
        files = {IMAGE: b'png', IMAGE.replace('.png', '_e.png'): b'glow'}
        self.assertEqual(run(doc, '1.21.1', files=files)[0], doc)
        new, _ = run(doc, '1.21.2', files=files)
        self.assertEqual(new['elements'], doc['elements'] + [
            {**box(uv=[0, 0, 8, 8], texture='#0_e'), 'light_emission': 15}])
        self.assertEqual(new['textures']['0_e'], 'mcd:item/swords/a_e')
        self.assertEqual(run(doc, '1.21.2', files={IMAGE: b'png'})[0], doc)

    def test_glow_with_parents_and_used_names(self):
        glow = IMAGE.replace('.png', '_e.png')
        base = {'assets/mcd/models/item/base.json': json.dumps(
            {'textures': {'0': 'mcd:item/swords/a'}, 'elements': [box()]}).encode(), glow: b'glow'}
        parent = {'parent': 'mcd:item/base'}
        overlay = {**box(texture='#0_e'), 'light_emission': 15}
        self.assertEqual(run({**parent, 'textures': {'0': 'block/stone'}}, '1.21.2', files=base)[0]['elements'], [box()])
        self.assertEqual(run({**parent, 'elements': [box()]}, '1.21.2', files=base)[0]['elements'], [box(), overlay])
        taken = {'textures': {'0': 'mcd:item/swords/a', '0_e': 'block/dirt'}, 'elements': [box()]}
        new, _ = run(taken, '1.21.2', files={glow: b'glow'})
        self.assertEqual(new['textures'], {**taken['textures'], '0_e_': 'mcd:item/swords/a_e'})

    def test_mixed_atlases(self):
        doc = {'textures': {'0': 'block/stone', '1': 'mcd:item/swords/a'}}
        glow = IMAGE.replace('.png', '_e.png')
        files = {IMAGE: b'png', IMAGE + '.mcmeta': b'{}', glow: b'glow'}
        self.assertEqual(run(doc, '1.21.10', files=files)[0], doc)
        new, out = run(doc, '1.21.11', files=files)
        copy = 'block/texturegiftos_compat/item/swords/a'
        self.assertEqual(new['textures'], {'0': 'block/stone', '1': f'mcd:{copy}'})
        self.assertEqual(out[f'assets/mcd/textures/{copy}.png'], b'png')
        self.assertEqual(out[f'assets/mcd/textures/{copy}.png.mcmeta'], b'{}')
        self.assertEqual(out[f'assets/mcd/textures/{copy}_e.png'], b'glow')
        with self.assertRaisesRegex(ValueError, 'not in this pack'):
            run({'textures': {'0': 'block/stone', '1': 'item/diamond'}}, '1.21.11')
        items_only = {'textures': {'1': 'mcd:item/swords/a'}}
        self.assertEqual(run(items_only, '1.21.11', files=files)[0], items_only)

    def test_item_definitions(self):
        path = 'assets/mcd/items/swords/a.json'
        self.assertNotIn(path, run({}, '1.21.3')[1])
        plain = {'model': {'type': 'minecraft:model', 'model': 'mcd:item/swords/a'}}
        self.assertEqual(json.loads(run({}, '1.21.5')[1][path]), plain)
        self.assertEqual(json.loads(run({}, '1.21.6')[1][path]), {**plain, 'oversized_in_gui': True})
        own = {path: b'{"model": {"type": "minecraft:empty"}}'}
        self.assertEqual(run({}, '1.21.5', files=own)[1][path], own[path])


if __name__ == '__main__':
    unittest.main()

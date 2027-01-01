"""Read Blockbench files: bones as item models, and animations as poses for item displays.

Blockbench and Minecraft both use 16 units for a block. In Blockbench the mob looks north (-Z).
"""
from __future__ import annotations

import base64
import json
import math

SIDES = ('north', 'east', 'south', 'west', 'up', 'down')
CENTRE = 8  # an item model turns around the middle of its block
LOWEST, HIGHEST = -16, 32  # Minecraft refuses models that reach further


def multiply(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(3)) for j in range(3)] for i in range(3)]


def turn(a, v):
    return [sum(a[i][k] * v[k] for k in range(3)) for i in range(3)]


def rotation(x, y, z):
    """Blockbench turns around X first, then Y, then Z."""
    (sx, cx), (sy, cy), (sz, cz) = ((math.sin(math.radians(a)), math.cos(math.radians(a))) for a in (x, y, z))
    return multiply(multiply([[cz, -sz, 0], [sz, cz, 0], [0, 0, 1]], [[cy, 0, sy], [0, 1, 0], [-sy, 0, cy]]),
                    [[1, 0, 0], [0, cx, -sx], [0, sx, cx]])


def quaternion(m):
    """Rotation matrix -> [x, y, z, w]."""
    w = 1 + m[0][0] + m[1][1] + m[2][2]
    if w > 1e-3:
        q = [m[2][1] - m[1][2], m[0][2] - m[2][0], m[1][0] - m[0][1], w]
    else:
        i = max(range(3), key=lambda n: m[n][n])
        j, k = (i + 1) % 3, (i + 2) % 3
        q = [0, 0, 0, m[k][j] - m[j][k]]
        q[i], q[j], q[k] = 1 + m[i][i] - m[j][j] - m[k][k], m[j][i] + m[i][j], m[k][i] + m[i][k]
    size = math.sqrt(sum(n * n for n in q))
    return [n / size for n in q]


def number(value):
    try:
        return float(value)
    except (TypeError, ValueError):
        raise ValueError(f'this keyframe has a formula, only numbers work: {value!r}') from None


class Blockbench:
    def __init__(self, path):
        self.path, self.data = path, json.loads(path.read_text(encoding='utf-8'))
        groups = {g['uuid']: g for g in self.data.get('groups', [])}
        cubes = {c['uuid']: c for c in self.data['elements']}
        self.bones, self.cubes = {}, {}  # name -> bone, name -> its cubes
        self.names = {}

        def walk(node, parent):
            group = {**node, **groups.get(node['uuid'], {})}  # before Blockbench 5 it was all in the outliner
            name = group['name']
            if name in self.bones:
                raise ValueError(f'{path.name}: two groups are called {name}')
            self.names[group['uuid']] = name
            self.bones[name] = {'parent': parent, 'origin': group.get('origin', [0, 0, 0]), 'rotation': group.get('rotation', [0, 0, 0])}
            self.cubes[name] = []
            for child in node['children']:
                if isinstance(child, dict):
                    walk(child, name)
                elif child in cubes and cubes[child].get('type', 'cube') == 'cube' and cubes[child].get('export', True):
                    self.cubes[name].append(cubes[child])

        for node in self.data['outliner']:
            if not isinstance(node, dict):
                raise ValueError(f'{path.name}: every cube has to be in a group')
            walk(node, None)
        self.parts = [name for name in self.bones if self.cubes[name]]
        self.animations = {a['name']: a for a in self.data.get('animations', [])}

    def texture_names(self, name):
        """The first texture is called like the model, the others get a number."""
        if not self.data['textures']:
            raise ValueError(f'{self.path.name}: it has no texture')
        return [name + (f'_{number}' if number else '') for number in range(len(self.data['textures']))]

    def textures(self, name):
        """{file name: bytes}. A texture with its frames below each other is animated."""
        files = {}
        for file, texture in zip(self.texture_names(name), self.data['textures']):
            files[f'{file}.png'] = base64.b64decode(texture['source'].split(',', 1)[1])
            width, height = self.frame(texture)
            if texture.get('height', height) * width > height * texture.get('width', width):
                files[f'{file}.png.mcmeta'] = json.dumps({'animation': {
                    'frametime': texture.get('frame_time', 1), 'width': texture['width'],
                    'height': round(texture['width'] * height / width)}}, indent=2).encode() + b'\n'
        return files

    def frame(self, texture):
        """What its faces measure in: the size of the texture, or of one frame if it is animated."""
        size = self.data['resolution']
        return texture.get('uv_width') or size['width'], texture.get('uv_height') or size['height']

    # ---- the model
    def shift(self, part):
        """How far the model is moved from its pivot, for parts that reach too far to one side."""
        origin, result = self.bones[part]['origin'], []
        for axis in range(3):
            low = min(min(c['from'][axis], c['to'][axis]) for c in self.cubes[part]) - origin[axis] + CENTRE
            high = max(max(c['from'][axis], c['to'][axis]) for c in self.cubes[part]) - origin[axis] + CENTRE
            if high - low > HIGHEST - LOWEST:
                raise ValueError(f'{self.path.name}: {part} is longer than {HIGHEST - LOWEST} units. Split it into two groups')
            result.append(max(LOWEST - low, 0) + min(HIGHEST - high, 0))
        return result

    def model(self, part, texture, tint=True):
        """One group as an item model."""
        size, names, used = self.data['resolution'], self.texture_names(texture), {0}
        move = [CENTRE - o + s for o, s in zip(self.bones[part]['origin'], self.shift(part))]
        elements = []
        for cube in self.cubes[part]:
            grow = cube.get('inflate', 0)
            element = {'from': [round(v - grow + m, 4) for v, m in zip(cube['from'], move)],
                       'to': [round(v + grow + m, 4) for v, m in zip(cube['to'], move)]}
            angles = cube.get('rotation', [0, 0, 0])
            if any(angles):
                element['rotation'] = {'origin': [round(v + m, 4) for v, m in zip(cube['origin'], move)],
                                       **dict(zip('xyz', angles))}
            if cube.get('light_emission'):
                element['light_emission'] = cube['light_emission']
            element['faces'] = {}
            for side in SIDES:
                face = cube['faces'].get(side, {})
                if face.get('texture') is None:
                    continue
                u1, v1, u2, v2 = face['uv']
                index = face['texture']
                width, height = self.frame(self.data['textures'][index])
                used.add(index)
                element['faces'][side] = {
                    'uv': [round(u1 * 16 / width, 5), round(v1 * 16 / height, 5),
                           round(u2 * 16 / width, 5), round(v2 * 16 / height, 5)],
                    'texture': f'#{index}', **({'rotation': face['rotation']} if face.get('rotation') else {}),
                    **({'tintindex': 0} if tint else {})}
            elements.append(element)
        return {'texture_size': [size['width'], size['height']],
                'textures': {**{str(index): names[index] for index in sorted(used)}, 'particle': texture}, 'elements': elements}

    # ---- the animations
    def value(self, animation, bone, channel, time):
        rest = [1, 1, 1] if channel == 'scale' else [0, 0, 0]
        for animator in self.animations[animation].get('animators', {}).items():
            if self.names.get(animator[0]) == bone:
                keys = sorted((k for k in animator[1]['keyframes'] if k['channel'] == channel), key=lambda k: k['time'])
                break
        else:
            return rest
        if not keys:
            return rest
        points = [[number(k['data_points'][0][axis]) for axis in 'xyz'] for k in keys]
        if time <= keys[0]['time']:
            return points[0]
        if time >= keys[-1]['time']:
            return points[-1]
        n = max(i for i, k in enumerate(keys) if k['time'] <= time)
        part = (time - keys[n]['time']) / (keys[n + 1]['time'] - keys[n]['time'])
        a, b = points[n], points[n + 1]
        smooth = 'catmullrom' in (keys[n]['interpolation'], keys[n + 1]['interpolation'])
        if keys[n]['interpolation'] == 'step':
            return a
        if not smooth:
            return [p + (q - p) * part for p, q in zip(a, b)]
        loops = self.animations[animation].get('loop') == 'loop' and len(keys) >= 3
        before = points[n - 1] if n else points[-2] if loops else a
        after = points[n + 2] if n + 2 < len(points) else points[1] if loops else b
        t, tt, ttt = part, part ** 2, part ** 3
        return [(2 * q - 2 * r + (r - p) / 2 + (s - q) / 2) * ttt + (-3 * q + 3 * r - (r - p) - (s - q) / 2) * tt + (r - p) / 2 * t + q
                for p, q, r, s in zip(before, a, b, after)]

    def matrix(self, animation, bone, time):
        """Where a bone is: (rotation matrix, place, scale)."""
        info = self.bones[bone]
        angles, move, scale = ([*self.value(animation, bone, channel, time)] for channel in ('rotation', 'position', 'scale'))
        own = rotation(*(a + b for a, b in zip(info['rotation'], angles)))
        if max(scale) - min(scale) > 1e-6:
            raise ValueError(f'{self.path.name}: {animation} stretches {bone}. It can only get bigger or smaller as a whole')
        if not info['parent']:
            return own, [o + m for o, m in zip(info['origin'], move)], scale[0]
        turned, place, size = self.matrix(animation, info['parent'], time)
        offset = [o - p + m for o, p, m in zip(info['origin'], self.bones[info['parent']]['origin'], move)]
        return multiply(turned, own), [p + size * v for p, v in zip(place, turn(turned, offset))], size * scale[0]

    def pose(self, animation, part, time, height, size=1):
        """The transformation of an item display that rides `height` blocks above the ground."""
        turned, place, scale = self.matrix(animation, part, time)
        place = [p - scale * v for p, v in zip(place, turn(turned, self.shift(part)))]
        x, y, z, w = quaternion(turned)
        # An item display shows its model the other way round
        return ([-place[0] / 16 * size, place[1] / 16 * size - height, -place[2] / 16 * size], [-x, y, -z, w], scale * size)

    def ticks(self, animation):
        return round(self.animations[animation]['length'] * 20)

    def events(self, animation):
        """Instructions of the effects timeline as [(tick, command)]."""
        effects = self.animations[animation].get('animators', {}).get('effects', {})
        return sorted((round(k['time'] * 20), line.strip()) for k in effects.get('keyframes', []) if k['channel'] == 'timeline'
                      for line in k['data_points'][0]['script'].splitlines() if line.strip())

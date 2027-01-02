"""Where the bosses and the bigger mobs live: arenas, camps and altars that the world generates, made of blocks by this file.

Each function with @site draws one into a Build: x and z are its size, y is the height, and layer 0 is the top of the ground.
A "stand" is where mobs of it stand. tools/mobs.py puts the result into the datapack.
"""
import gzip
import io
import json
import math
import random
import struct
from functools import cache

DATA_VERSION = 4786  # Minecraft 26.1. Newer versions translate the blocks when they load them

SITES = {}


def site(name, size, mobs, biomes, returns, kind='camps', weight=1, deep=0):
    """`returns`: days until its mobs are back after somebody killed them all. `deep`: layers below the ground."""
    def register(draw):
        SITES[name] = {'size': size, 'mobs': mobs, 'biomes': biomes, 'returns': returns, 'kind': kind, 'weight': weight,
                       'deep': deep, 'draw': draw}
        return draw
    return register


# How far apart they are, in chunks: on average, and at least
SPREAD = {'arenas': {'spacing': 48, 'separation': 20, 'salt': 71834201, 'not_near': ('mobs:camps', 4)},
          'camps': {'spacing': 28, 'separation': 10, 'salt': 52290713, 'not_near': ('minecraft:villages', 5)}}


class Build:
    def __init__(self, size, seed):
        self.w, self.h, self.d = size
        self.blocks, self.nbt, self.stands = {}, {}, []
        self.rng = random.Random(seed)
        self.c = (self.w - 1) // 2, (self.d - 1) // 2
        self.soft = {(i, j): self.rng.random() for i in range(-1, self.w // 5 + 3) for j in range(-1, self.d // 5 + 3)}

    def patch(self, x, z):
        """A number from 0 to 1 that changes slowly from place to place."""
        i, j = x // 5, z // 5
        u, v = ((t % 5 / 5) ** 2 * (3 - 2 * (t % 5 / 5)) for t in (x, z))
        near = [self.soft[i + a, j + b] for a in (0, 1) for b in (0, 1)]
        value = (near[0] * (1 - v) + near[1] * v) * (1 - u) + (near[2] * (1 - v) + near[3] * v) * u
        return min(max((value - .5) * 1.5 + .5, 0), .999)

    def pick(self, block, floor=None):
        """A block, or one of {block: how often}. On the floor the same ones lie together, in the order they are written."""
        if isinstance(block, dict) and floor:
            at = min(max(self.patch(*floor) + self.rng.uniform(-.13, .13), 0), .999) * sum(block.values())
            for name, share in block.items():
                at -= share
                if at < 0:
                    return name
        if isinstance(block, dict):
            block = self.rng.choices(list(block), list(block.values()))[0]
        return block

    def set(self, x, y, z, block, keep=False):
        x, y, z = round(x), round(y), round(z)
        if 0 <= x < self.w and 0 <= y < self.h and 0 <= z < self.d and not (keep and self.solid(x, y, z)):
            block = self.pick(block, (x, z) if y == 0 else None)
            if block:
                self.blocks[x, y, z] = block

    def get(self, x, y, z):
        return self.blocks.get((x, y, z), 'air')

    def solid(self, x, y, z):
        return self.get(x, y, z) != 'air'

    def box(self, x1, y1, z1, x2, y2, z2, block, chance=1):
        for x in range(min(x1, x2), max(x1, x2) + 1):
            for y in range(min(y1, y2), max(y1, y2) + 1):
                for z in range(min(z1, z2), max(z1, z2) + 1):
                    if chance == 1 or self.rng.random() < chance:
                        self.set(x, y, z, block)

    def disc(self, r, y, block, inner=-1, x=None, z=None, chance=1, ragged=0):
        cx, cz = self.c if x is None else (x, z)
        for i in range(math.floor(cx - r), math.ceil(cx + r) + 1):
            for j in range(math.floor(cz - r), math.ceil(cz + r) + 1):
                if inner < math.hypot(i - cx, j - cz) <= r - ragged * self.rng.random() \
                        and (chance == 1 or self.rng.random() < chance):
                    self.set(i, y, j, block)

    def clear(self, r, h):
        """Nothing of the land stays above the ground here."""
        for y in range(1, h):
            self.disc(r, y, 'air')

    def around(self, r, count, start=0.0):
        """(x, z, angle) of points on a circle."""
        for i in range(count):
            a = start + math.tau * i / count
            yield round(self.c[0] + r * math.sin(a)), round(self.c[1] - r * math.cos(a)), a

    def pillar(self, x, z, h, block, top=None, wide=1, y=1):
        for i in range(x, x + wide):
            for j in range(z, z + wide):
                own = h - (self.rng.randrange(3) if wide > 1 and not top else 0)
                for k in range(own):
                    self.set(i, y + k, j, block)
        if top:
            self.set(x, y + h, z, top)

    def wall(self, x1, z1, x2, z2, h, block, ruin=0, y=1):
        """A straight wall whose top is broken: `ruin` blocks are missing at most."""
        steps = max(abs(x2 - x1), abs(z2 - z1), 1)
        gone = self.rng.random() * ruin
        for i in range(steps + 1):
            gone = min(max(gone + self.rng.uniform(-1.2, 1.2), 0), ruin)
            for k in range(h - round(gone)):
                self.set(x1 + (x2 - x1) * i / steps, y + k, z1 + (z2 - z1) * i / steps, block)

    def scatter(self, r, block, chance, y=1, inner=0, on_floor=True):
        for i in range(self.w):
            for j in range(self.d):
                if inner <= math.hypot(i - self.c[0], j - self.c[1]) <= r and self.rng.random() < chance \
                        and not self.solid(i, y, j) and (not on_floor or self.solid(i, y - 1, j)):
                    self.set(i, y, j, block)

    def heap(self, x, z, r, block, y=1):
        for k in range(math.ceil(r)):
            self.disc(r - k - self.rng.random() * .4, y + k, block, x=x, z=z)

    def chest(self, x, y, z, loot, block='chest[facing=south]'):
        self.set(x, y, z, block)
        self.nbt[x, y, z] = {'id': 'minecraft:barrel' if block.startswith('barrel') else 'minecraft:chest', 'LootTable': loot}

    def stand(self, x, y, z, mob, *tags):
        """Here a mob appears. `maybe`: every second time. `pack`: all of these, or none of them."""
        self.stands.append((x + .5, y, z + .5, ['mobs.stand', f'mobs.stand_{mob}', *(f'mobs.{tag}' for tag in tags)]))

    def connected(self):
        """Fences, walls, bars and panes reach out to what is beside them: the world generator does not do that."""
        sides = {'north': (0, -1), 'south': (0, 1), 'west': (-1, 0), 'east': (1, 0)}
        thin = ('_fence', '_wall', 'iron_bars', '_pane')
        family = lambda name: next((t for t in thin if name.endswith(t)), None) if not name.endswith('wall_banner') else None
        loose = ('air', 'web', 'carpet', 'campfire', 'lantern', 'candle', 'torch', 'chain', 'slab', 'stairs', 'bush', 'grass', 'fern', 'banner',
                 'skull', 'head', 'rod', 'vine', 'roots', 'mushroom', 'flower', 'fungus', 'plate', 'chest', 'bell', 'bed', 'cauldron', 'lichen', 'snow',
                 'gate', 'lectern', 'pot', 'tulip', 'bluet', 'poppy', 'allium', 'daisy', 'petals', 'leaves', 'anvil', 'water', 'egg', 'dripstone')
        done = {}
        for (x, y, z), block in self.blocks.items():
            kind = family(block)
            if kind:
                joins = {}
                for side, (i, j) in sides.items():
                    other = self.get(x + i, y, z + j).split('[')[0]
                    joins[side] = family(other) in ((kind,) if kind == '_fence' else thin[1:]) if family(other) else \
                        not any(other.endswith(word) for word in loose)
                if kind == '_wall':
                    above = self.get(x, y + 1, z)
                    tall = family(above) == '_wall' or not any(above.split('[')[0].endswith(word) for word in loose)
                    straight = joins['north'] == joins['south'] != joins['east'] == joins['west']
                    state = {side: ('tall' if tall else 'low') if on else 'none' for side, on in joins.items()}
                    state['up'] = str(not straight or above != 'air').lower()
                else:
                    state = {side: str(on).lower() for side, on in joins.items()}
                block = f'{block}[{",".join(f"{k}={v}" for k, v in sorted(state.items()))}]'
            done[x, y, z] = block
        return done


# ---------------------------------------------------------------- the arenas

ASH = {'polished_blackstone_bricks': 9, 'cracked_polished_blackstone_bricks': 6, 'blackstone': 4, 'gravel': 2, 'basalt': 1, 'gray_concrete': 1}
ASH_WALL = {'polished_blackstone_bricks': 8, 'cracked_polished_blackstone_bricks': 5, 'deepslate_bricks': 2, 'blackstone': 2}


@site('king_arena', (47, 20, 47), ['king'], ['plains', 'sunflower_plains', 'meadow'], 5, 'arenas')
def king_arena(b):
    """The throne hall of a burnt castle, without its roof."""
    cx, cz = b.c
    b.clear(23, 20)
    b.disc(22, 0, ASH, ragged=2)
    b.box(cx - 2, 0, cz - 12, cx + 2, 0, cz + 21, {'red_nether_bricks': 5, 'polished_blackstone_bricks': 2})
    for side in (-1, 1):
        x = cx + side * 17
        b.wall(x, cz - 17, x, cz + 17, 11, ASH_WALL, ruin=8)
        b.wall(x + side, cz - 17, x + side, cz + 17, 7, ASH_WALL, ruin=6)
        for z in range(cz - 12, cz + 15, 6):  # windows
            b.box(x, 4, z, x + side, 7, z + 1, 'air')
        for i, z in enumerate(range(cz - 14, cz + 16, 7)):
            h = b.rng.choice((5, 8, 11, 12))
            b.pillar(cx + side * 11, z, h, 'polished_basalt[axis=y]', 'chiseled_polished_blackstone' if h > 7 else 'polished_blackstone_slab[type=bottom]')
            b.box(cx + side * 11 - 1, 1, z - 1, cx + side * 11 + 1, 1, z + 1, 'polished_blackstone_bricks')
            if h > 7:
                b.set(cx + side * 11, h + 2, z, 'campfire[lit=true]')
        b.wall(cx + side * 17, cz + 17, cx + side * 4, cz + 17, 9, ASH_WALL, ruin=6)
    b.wall(cx - 17, cz - 17, cx + 17, cz - 17, 15, ASH_WALL, ruin=4)
    b.wall(cx - 17, cz - 18, cx + 17, cz - 18, 9, ASH_WALL, ruin=5)
    # His seat
    for k in range(4):
        b.box(cx - 7 + k, 1 + k, cz - 16, cx + 7 - k, 1 + k, cz - 8 - k, {'polished_blackstone_bricks': 5, 'cracked_polished_blackstone_bricks': 2})
        b.box(cx - 2, 1 + k, cz - 7 - k, cx + 2, 1 + k, cz - 7 - k, 'polished_blackstone_brick_stairs[facing=north]')
    b.box(cx - 2, 5, cz - 15, cx + 2, 8, cz - 15, 'polished_blackstone')
    b.box(cx - 1, 9, cz - 15, cx + 1, 11, cz - 15, 'polished_blackstone')
    b.set(cx, 12, cz - 15, 'gilded_blackstone')
    b.set(cx, 9, cz - 15, 'gilded_blackstone')
    b.set(cx, 5, cz - 14, 'polished_blackstone_stairs[facing=north]')
    for side in (-1, 1):
        b.box(cx + side, 5, cz - 14, cx + side, 6, cz - 14, 'polished_blackstone_wall')
        b.set(cx + side * 3, 5, cz - 13, 'netherrack')
        b.set(cx + side * 3, 6, cz - 13, 'fire')
        b.box(cx + side * 5, 7, cz - 16, cx + side * 5, 7, cz - 16, 'red_wall_banner[facing=south]')
        b.box(cx + side * 9, 8, cz - 16, cx + side * 9, 8, cz - 16, 'black_wall_banner[facing=south]')
    b.scatter(16, {'polished_blackstone_brick_slab[type=bottom]': 3, 'cobbled_deepslate': 2, 'light_gray_carpet': 4, 'gray_carpet': 4, 'dead_fire_coral_fan[waterlogged=false]': 0}, .035, inner=5)
    b.scatter(22, {'blackstone': 2, 'gray_carpet': 3, 'polished_blackstone_wall': 1}, .05, inner=18)
    b.stand(cx, 1, cz - 4, 'king')


@site('dusk_arena', (45, 20, 45), ['dusk'], ['taiga', 'old_growth_pine_taiga', 'old_growth_spruce_taiga', 'windswept_forest'], 5, 'arenas')
def dusk_arena(b):
    """A shooting ground with dark spires to hide behind."""
    cx, cz = b.c
    b.clear(21, 20)
    b.disc(21, 0, {'deepslate_tiles': 6, 'cracked_deepslate_tiles': 3, 'cobbled_deepslate': 2, 'tuff': 2, 'gravel': 1}, ragged=2)
    for r in (7, 14):
        b.disc(r + .5, 0, {'calcite': 5, 'deepslate_tiles': 1}, inner=r - .6)
    for x, z, a in b.around(10, 8):
        for s in range(8, 14):
            b.set(cx + s * math.sin(a), 0, cz - s * math.cos(a), 'purpur_block')
    b.disc(3.5, 0, 'polished_deepslate')
    b.disc(1.5, 0, 'crying_obsidian')
    for i, (x, z, a) in enumerate(b.around(10.5, 6, .5)):  # the spires
        h = (13, 7, 10, 15, 8, 11)[i]
        for dx, dz, less in ((0, 0, 0), (1, 0, 3), (-1, 0, 4), (0, 1, 2), (0, -1, 5), (1, 1, 7), (-1, -1, 8)):
            b.pillar(x + dx, z + dz, max(h - less, 1), {'obsidian': 2, 'blackstone': 4, 'deepslate_tiles': 4, 'crying_obsidian': 1})
        b.set(x, h + 1, z, 'amethyst_block')
        b.set(x, h + 2, z, 'amethyst_cluster[facing=up]')
    for i, (x, z, a) in enumerate(b.around(16, 12, .26)):  # low walls for cover
        if i % 3:
            dx, dz = math.cos(a), math.sin(a)
            for s in (-2, -1, 0, 1, 2):
                for k in range(3 - (abs(s) == 2) - b.rng.randrange(2)):
                    b.set(x + dx * s, 1 + k, z + dz * s, {'deepslate_brick_wall': 2, 'deepslate_bricks': 5, 'cracked_deepslate_bricks': 3})
    for i, (x, z, a) in enumerate(b.around(20, 10, .31)):
        b.pillar(x, z, 4, 'dark_oak_log[axis=y]', 'dark_oak_fence')
        b.set(x, 6, z, 'soul_lantern[hanging=false]')
    for x, z, a in b.around(20, 4, .0):  # what he shoots at
        b.pillar(x, z, 2, 'hay_block[axis=y]', 'target')
        b.set(x, 2, z, 'target')
    b.scatter(20, {'purple_candle[candles=3,lit=true]': 1, 'purple_carpet': 1, 'cobbled_deepslate_slab[type=bottom]': 3}, .03, inner=6)
    b.stand(cx, 1, cz, 'dusk')


@site('rider_arena', (31, 14, 47), ['rider'], ['snowy_plains', 'snowy_taiga', 'ice_spikes'], 5, 'arenas')
def rider_arena(b):
    """A tilting yard under snow. Its walls are what stops his charge."""
    cx, cz = b.c
    b.box(0, 1, 0, 30, 13, 46, 'air')
    b.box(0, 0, 0, 30, 0, 46, {'snow_block': 9, 'packed_ice': 1, 'gravel': 2, 'light_gray_concrete': 1})
    b.box(cx - 8, 0, 4, cx - 4, 0, 42, {'gravel': 4, 'snow_block': 2, 'tuff': 2})
    b.box(cx + 4, 0, 4, cx + 8, 0, 42, {'gravel': 4, 'snow_block': 2, 'tuff': 2})
    stone = {'stone_bricks': 7, 'cracked_stone_bricks': 4, 'andesite': 2, 'cobblestone': 2}
    for x in (1, 29):
        b.wall(x, 1, x, 45, 5, stone, ruin=1.6)
        for z in range(1, 46, 11):
            b.pillar(x, z, 7, stone, 'stone_brick_wall')
            b.set(x, 9, z, 'soul_lantern[hanging=false]')
        for z in range(6, 42, 11):
            b.set(x + (1 if x < 9 else -1), 4, z, 'stone_bricks')
            b.set(x + (1 if x < 9 else -1), 3, z, f'white_wall_banner[facing={"east" if x < 9 else "west"}]')
            b.set(x + (1 if x < 9 else -1), 4, z, 'air')
            b.set(x, 3, z, 'stone_bricks')
    for z in (1, 45):
        b.wall(1, z, 11, z, 6, stone, ruin=2)
        b.wall(19, z, 29, z, 6, stone, ruin=2)
        for x in (11, 19):
            b.pillar(x, z, 8, stone, 'stone_brick_wall')
        b.box(11, 9, z, 19, 9, z, 'spruce_planks')
        b.box(14, 10, z, 16, 10, z, 'bone_block[axis=x]')
        b.set(15, 11, z, 'skeleton_skull[rotation=8]')
        for x in (13, 17):
            b.set(x, 8, z, 'iron_chain[axis=y]')
            b.set(x, 7, z, 'soul_lantern[hanging=true]')
    for z in range(9, 38):  # the barrier between the two lanes, broken in many places
        if z % 9 not in (0, 1, 2) and b.rng.random() < .85:
            b.set(cx, 1, z, 'spruce_fence')
            if b.rng.random() < .5:
                b.set(cx, 2, z, {'white_carpet': 3, 'light_gray_carpet': 1})
    for x, z in ((4, 12), (4, 30), (26, 18), (26, 36)):  # those he beat
        b.box(x - 1, 1, z, x + 1, 1, z, 'stone_brick_slab[type=bottom]')
        b.set(x, 1, z - 1, 'cobbled_deepslate_wall')
        b.set(x, 2, z - 1, 'skeleton_skull[rotation=8]')
    for x in range(2, 29):
        for z in range(2, 45):
            if b.rng.random() < .3 and not b.solid(x, 1, z) and b.get(x, 0, z) == 'snow_block':
                b.set(x, 1, z, f'snow[layers={b.rng.randint(1, 3)}]')
    b.stand(cx - 6, 1, 9, 'rider')


WEB_ROCK = {'tuff': 5, 'cobbled_deepslate': 4, 'deepslate': 3, 'mossy_cobblestone': 1}


@site('brood_arena', (45, 42, 45), ['brood'], ['jungle', 'sparse_jungle', 'bamboo_jungle', 'dark_forest', 'forest'], 5, 'arenas', deep=36)
def brood_arena(b):
    """A cave full of webs, below a hole in the ground. A stair winds down around the stone in the middle."""
    cx, cz = b.c
    ground = 36
    # What is not set stays as the land is
    for x in range(b.w):
        for z in range(b.d):
            r = math.hypot(x - cx, z - cz)
            bump = math.sin(x * .9) * .5 + math.cos(z * .8 + x * .3) * .5
            for y in range(0, 18):
                size = 19.5 * math.sqrt(max(0, 1 - ((y - 3) / 13.5) ** 2)) + bump
                if r <= size:
                    b.set(x, y, z, 'air' if y > 0 else WEB_ROCK)
                elif r <= size + 2.2:
                    b.set(x, y, z, WEB_ROCK)
            for y in range(13, ground + 1):
                hole = 5 + bump * .4 + max(0, y - ground + 3) * .7
                if r <= hole:
                    b.set(x, y, z, 'air')
                elif r <= hole + 1.6 and y > 15 and not (y > ground - 3 and b.rng.random() < .3):
                    b.set(x, y, z, {**WEB_ROCK, 'rooted_dirt': 2} if y > 24 else WEB_ROCK)
    for y in range(1, ground - 1):  # the stone in the middle, and the stair around it
        b.disc(1.1 + (2.2 if y < 2 else 0), y, WEB_ROCK)
    for i in range((ground - 1) * 4):
        y, a = 1 + i / 4, i * .42 / 2
        for r in (2, 3):
            x, z = round(cx + r * math.sin(a)), round(cz + r * math.cos(a))
            half = 'bottom' if y % 1 < .5 else 'top'
            b.set(x, math.floor(y), z, f'cobbled_deepslate_slab[type={half}]')
            for k in range(1, 4):
                if not b.get(x, math.floor(y) + k, z).startswith('cobbled_deepslate_slab'):
                    b.set(x, math.floor(y) + k, z, 'air')
    b.disc(19, 0, {'tuff': 5, 'gravel': 2, 'cobbled_deepslate': 3, 'white_wool': 1, 'mud': 1})
    def roof(x, z):
        return next((y for y in range(2, 20) if b.solid(x, y, z)), None)
    for _ in range(95):  # webs on the walls and the ceiling
        a, r = b.rng.random() * math.tau, b.rng.uniform(7, 19)
        x, z = round(cx + r * math.sin(a)), round(cz + r * math.cos(a))
        y = roof(x, z)
        if y and y > 3:
            for k in range(b.rng.randint(1, 3)):
                b.set(x, y - 1 - k, z, 'cobweb', keep=True)
    for _ in range(9):  # what she caught hangs from the ceiling
        a, r = b.rng.random() * math.tau, b.rng.uniform(8, 15)
        x, z = round(cx + r * math.sin(a)), round(cz + r * math.cos(a))
        y = roof(x, z)
        if y and y > 8:
            long = b.rng.randint(1, 3)
            b.box(x, y - long, z, x, y - 1, z, 'iron_chain[axis=y]')
            b.box(x, y - long - 2, z, x, y - long - 1, z, 'white_wool')
            b.set(x, y - long - 3, z, 'cobweb')
    for x, z, a in b.around(15.5, 9, .2):  # eggs along the walls, and what is left of others
        b.heap(x, z, b.rng.choice((1.2, 1.9)), {'white_wool': 4, 'bone_block[axis=y]': 1, 'cobweb': 2, 'light_gray_wool': 1})
    for x, z, a in b.around(17, 7, .5):
        b.set(x, 1, z, 'shroomlight')
        b.set(x, 2, z, 'cobweb')
    b.scatter(17, {'skeleton_skull[rotation=3]': 1, 'bone_block[axis=x]': 1, 'cobweb': 3, 'brown_mushroom': 2}, .025, inner=6)
    for x, z, a in b.around(7.5, 9, .1):  # around the hole
        b.set(x, ground + 1, z, {'cobweb': 3, 'mossy_cobblestone': 3, 'mossy_cobblestone_wall': 2})
        b.set(x, ground, z, 'mossy_cobblestone')
    b.chest(cx + 13, 1, cz + 10, 'minecraft:chests/simple_dungeon')
    b.stand(cx + 10, 1, cz - 8, 'brood')


@site('warden_arena', (43, 16, 43), ['warden'], ['swamp', 'mangrove_swamp', 'old_growth_birch_forest'], 5, 'arenas')
def warden_arena(b):
    """An old graveyard with a crypt."""
    cx, cz = b.c
    b.box(1, 1, 1, 41, 15, 41, 'air')
    b.box(1, 0, 1, 41, 0, 41, {'soul_soil': 5, 'gravel': 3, 'tuff': 2, 'packed_mud': 3, 'mossy_cobblestone': 1})
    b.box(cx - 1, 0, 12, cx + 1, 0, 41, {'mossy_cobblestone': 3, 'cobblestone': 2, 'gravel': 2})
    b.disc(6, 0, {'mossy_stone_bricks': 3, 'cracked_stone_bricks': 2, 'gravel': 1}, x=cx, z=cz + 4)
    stone = {'mossy_stone_bricks': 5, 'stone_bricks': 3, 'cracked_stone_bricks': 3, 'mossy_cobblestone': 2}
    for s in range(1, 42):  # the fence
        for x, z in ((s, 1), (s, 41), (1, s), (41, s)):
            if z == 41 and abs(x - cx) < 3:
                continue
            b.set(x, 1, z, stone)
            if s % 8 == 1:
                b.pillar(x, z, 4, stone, 'stone_brick_slab[type=bottom]')
            elif b.rng.random() < .88:
                b.box(x, 2, z, x, 3, z, 'iron_bars')
    for x in (cx - 3, cx + 3):  # the gate
        b.pillar(x, 41, 6, stone, 'chiseled_stone_bricks')
        b.set(x, 8, 41, 'soul_campfire[lit=true]')
    for x in range(5, 39, 5):  # the graves
        for z in range(17, 39, 5):
            if abs(x - cx) < 4 or b.rng.random() < .12:
                continue
            b.set(x, 1, z, b.rng.choice(('mossy_cobblestone_wall', 'stone_brick_wall', 'chiseled_stone_bricks', 'mossy_stone_bricks')))
            if b.rng.random() < .5:
                b.set(x, 2, z, {'skeleton_skull[rotation=0]': 1, 'stone_brick_slab[type=bottom]': 2, 'candle[candles=2,lit=true]': 1})
            b.box(x, 0, z + 1, x, 0, z + 2, {'soul_sand': 3, 'brown_terracotta': 1, 'bone_block[axis=z]': 1})
            if b.rng.random() < .3:
                b.set(x, 1, z + 2, {'wither_rose': 1, 'dead_bush': 3})
    # The crypt, and the bell he rings
    b.box(cx - 6, 1, 3, cx + 6, 6, 11, stone)
    b.box(cx - 4, 1, 4, cx + 4, 5, 10, 'air')
    b.box(cx - 1, 1, 11, cx + 1, 3, 11, 'air')
    b.set(cx, 4, 11, 'air')
    for k in range(4):
        b.box(cx - 7 + k * 2, 7 + k, 2, cx + 7 - k * 2, 7 + k, 12, {'dark_oak_planks': 3, 'mossy_cobblestone': 2})
    b.box(cx - 1, 1, 5, cx + 1, 1, 7, 'deepslate_tiles')
    b.box(cx - 1, 2, 5, cx + 1, 2, 7, 'deepslate_tile_slab[type=bottom]')
    for x in (cx - 4, cx + 4):
        for z in (4, 10):
            b.box(x, 1, z, x, 1, z, 'candle[candles=4,lit=true]')
    b.chest(cx, 1, 4, 'minecraft:chests/simple_dungeon')
    for x in (cx - 2, cx + 2):
        b.pillar(x, cz + 4, 5, 'dark_oak_log[axis=y]')
    b.box(cx - 2, 6, cz + 4, cx + 2, 6, cz + 4, 'dark_oak_log[axis=x]')
    b.set(cx, 5, cz + 4, 'bell[attachment=ceiling,facing=north]')
    for x, z in ((6, 8), (36, 9), (9, 27), (34, 30)):  # dead trees
        h = b.rng.randint(6, 9)
        b.pillar(x, z, h, 'dark_oak_wood[axis=y]')
        for _ in range(4):
            dx, dz = b.rng.choice(((1, 0), (-1, 0), (0, 1), (0, -1)))
            y = b.rng.randint(4, h)
            for s in range(1, b.rng.randint(2, 4)):
                b.set(x + dx * s, y + s // 2, z + dz * s, f'dark_oak_wood[axis={"x" if dx else "z"}]')
        b.set(x + 1, 1, z, 'cobweb')
    b.scatter(20, {'dead_bush': 3, 'brown_mushroom': 1, 'cobweb': 1}, .02, inner=8)
    b.stand(cx, 1, cz - 4, 'warden')


@site('wyrm_arena', (47, 14, 47), ['wyrm'], ['desert'], 5, 'arenas')
def wyrm_arena(b):
    """A ring of old walls around burnt sand."""
    cx, cz = b.c
    b.clear(23, 14)
    b.disc(23, 0, {'sandstone': 4, 'smooth_sandstone': 2, 'cut_sandstone': 1}, ragged=1.5)
    b.disc(18, 0, {'sand': 9, 'suspicious_sand': 0, 'gravel': 3, 'light_gray_concrete_powder': 2, 'gray_concrete_powder': 2, 'sandstone': 2})
    b.disc(7, 0, {'gray_concrete_powder': 4, 'gravel': 3, 'sand': 2, 'magma_block': 1}, ragged=2)
    sand = {'sandstone': 4, 'cut_sandstone': 4, 'smooth_sandstone': 3, 'chiseled_sandstone': 1}
    for i, (x, z, a) in enumerate(b.around(20, 20)):  # arches, two floors high, and many have fallen
        fallen = b.rng.random()
        h = 10 if fallen < .45 else 6 if fallen < .75 else 3
        b.pillar(x, z, h, sand, 'sandstone_wall' if h < 10 else None)
        for s in range(1, 40):
            t = a + math.tau / 20 * s / 40
            for r in (20, 21):
                px, pz = cx + r * math.sin(t), cz - r * math.cos(t)
                if h > 5:
                    b.set(px, 6 if h == 6 else 5, pz, sand)
                    b.set(px, 6, pz, 'smooth_sandstone_slab[type=bottom]', keep=True)
                if h > 9:
                    b.set(px, 10, pz, sand)
                if h > 5 and abs(s - 20) > 9:
                    for y in range(1, 5 if r == 20 else 6):
                        b.set(px, y, pz, sand)
                elif h > 5 and abs(s - 20) > 6:
                    b.set(px, 4, pz, sand)
                elif h < 6:
                    b.set(px, 1, pz, {'sandstone': 3, 'sandstone_slab[type=bottom]': 2, 'air': 2})
    for side in (-1, 1):  # two gates
        b.box(cx - 2, 1, cz + side * 19, cx + 2, 4, cz + side * 22, 'air')
    for x, z, a in b.around(15, 6, .4):
        b.pillar(x, z, b.rng.choice((2, 3, 5)), 'cut_sandstone', 'campfire[lit=true]')
    # What is left of an older one
    for k in range(7):
        x, z = cx - 9 + k * 2, cz + 9 - round(math.sin(k) * 2)
        h = 3 - abs(k - 3) // 2
        b.box(x, 1, z - 2, x, h, z - 2, 'bone_block[axis=y]')
        b.box(x, 1, z + 2, x, h, z + 2, 'bone_block[axis=y]')
        b.set(x, h + 1, z - 1, 'bone_block[axis=z]')
        b.set(x, h + 1, z + 1, 'bone_block[axis=z]')
    b.scatter(18, {'dead_bush': 3, 'sandstone_slab[type=bottom]': 2, 'skeleton_skull[rotation=5]': 1}, .02, inner=8)
    b.stand(cx, 1, cz, 'wyrm')


@site('countess_arena', (35, 30, 47), ['countess'], ['pale_garden', 'dark_forest', 'cherry_grove', 'birch_forest'], 5, 'arenas')
def countess_arena(b):
    """A black cathedral. Where its roof has fallen in, the sun takes her armour away."""
    cx, cz = b.c
    b.box(3, 1, 1, 31, 26, 45, 'air')
    wall = {'deepslate_bricks': 7, 'cracked_deepslate_bricks': 3, 'deepslate_tiles': 2, 'polished_deepslate': 1}
    b.box(2, 0, 0, 32, 0, 46, {'polished_deepslate': 4, 'deepslate_tiles': 4, 'cracked_deepslate_tiles': 2})
    b.box(cx - 1, 1, 9, cx + 1, 1, 44, 'red_carpet')
    for side in (-1, 1):
        x = cx + side * 13
        b.box(x, 1, 2, x, 11, 44, wall)
        for z in range(5, 44, 6):
            b.box(x, 3, z, x, 9, z + 2, 'red_stained_glass')
            b.set(x, 9, z, wall); b.set(x, 9, z + 2, wall)
            b.set(x, 10, z + 1, 'red_stained_glass')
            b.box(x + side, 1, z - 2, x + side, 9, z - 2, wall)  # buttresses
            b.box(x + side * 2, 1, z - 2, x + side * 2, 5, z - 2, wall)
        for z in range(9, 42, 8):  # pillars inside
            b.pillar(cx + side * 7, z, 13, 'polished_basalt[axis=y]')
            b.box(cx + side * 7 - 1, 1, z - 1, cx + side * 7 + 1, 1, z + 1, 'polished_blackstone')
    for z in (2, 44):
        for x in range(cx - 13, cx + 14):
            b.box(x, 1, z, x, 11 + max(0, 13 - abs(x - cx)), z, wall)
    for k in range(14):  # the roof
        for side in (-1, 1):
            for z in range(1, 46):
                hole = math.hypot((z - 26) / 8, (k - 9) / 5) if side > 0 else math.hypot((z - 15) / 5, (k - 8) / 4)
                if hole > 1 + b.rng.random() * .25:
                    b.set(cx + side * (14 - k), 11 + k, z, f'deepslate_tile_stairs[facing={"east" if side < 0 else "west"}]')
                    if k and 2 < z < 44:
                        b.set(cx + side * (14 - k), 10 + k, z, 'dark_oak_planks')
    for z in range(1, 46):
        if b.rng.random() < .9:
            b.set(cx, 24, z, 'deepslate_tile_slab[type=bottom]')
    b.box(cx - 1, 1, 44, cx + 1, 4, 44, 'air')  # the door, and a round window above it
    b.set(cx, 5, 44, 'air')
    for z in (2, 44):
        for x in range(cx - 4, cx + 5):
            for y in range(9, 18):
                if math.hypot(x - cx, y - 13) < 3.9:
                    b.set(x, y, z, {'red_stained_glass': 4, 'magenta_stained_glass': 1, 'black_stained_glass': 1})
    for z in range(20, 41, 4):  # benches
        for side in (-1, 1):
            for x in range(3, 6):
                if b.rng.random() < .75:
                    b.set(cx + side * x, 1, z, 'dark_oak_stairs[facing=south]')
    # Her altar, and where she sleeps
    b.box(cx - 6, 1, 4, cx + 6, 1, 10, 'polished_blackstone_bricks')
    b.box(cx - 4, 1, 11, cx + 4, 1, 11, 'polished_blackstone_brick_stairs[facing=north]')
    b.box(cx - 2, 2, 5, cx + 2, 2, 6, 'polished_blackstone')
    b.box(cx - 1, 3, 5, cx + 1, 3, 6, 'dark_oak_slab[type=bottom]')
    for x in (cx - 5, cx + 5):
        for z in (5, 9):
            b.pillar(x, z, 2, 'polished_blackstone_wall', 'red_candle[candles=4,lit=true]', y=2)
    for z in (15, 23, 31, 39):  # chandeliers
        top = 20
        b.box(cx, 14, z, cx, 24, z, 'iron_chain[axis=y]')
        b.set(cx, 13, z, 'dark_oak_planks')
        for dx, dz in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            b.set(cx + dx, 13, z + dz, 'dark_oak_fence')
            b.set(cx + dx, 12, z + dz, 'lantern[hanging=true]')
    for x in (cx - 12, cx + 12):
        for z in range(10, 41, 6):
            b.set(x, 4, z, f'red_wall_banner[facing={"east" if x < cx else "west"}]')
    b.scatter(12, {'deepslate_tile_slab[type=bottom]': 2, 'cobbled_deepslate': 1, 'redstone_wire': 0, 'rose_bush': 0}, .03)
    b.stand(cx, 1, 15, 'countess')


@site('colossus_arena', (47, 20, 47), ['colossus'], ['badlands', 'eroded_badlands', 'wooded_badlands', 'savanna', 'savanna_plateau'], 5, 'arenas')
def colossus_arena(b):
    """The bones of something much bigger."""
    cx, cz = b.c
    b.clear(23, 20)
    b.disc(22, 0, {'red_sandstone': 3, 'terracotta': 4, 'orange_terracotta': 3, 'gravel': 2, 'brown_terracotta': 2, 'bone_block[axis=x]': 1}, ragged=2)
    for i, z in enumerate(range(cz - 11, cz + 17, 5)):  # ribs
        r = 13 - abs(i - 2) * .8
        for side in (-1, 1):
            broken = b.rng.choice((.72, .5)) if (i, side) in ((1, 1), (3, -1), (4, 1)) else 1
            for s in range(60):
                t = s / 59 * broken
                x, y = cx + side * r * math.cos(t * math.pi / 2 * .93) * (1 + .18 * math.sin(t * math.pi)), 1 + 13 * math.sin(t * math.pi / 2)
                lean = round(2 * math.sin(t * math.pi / 2))
                b.set(x, y, z - lean, f'bone_block[axis={"y" if t < .5 else "x"}]')
                if t < .45:
                    b.set(x + side, y, z - lean, 'bone_block[axis=y]')
    for z in range(cz - 15, cz + 15):  # the spine above, where it still holds
        if abs(z - cz + 1) > 3:
            b.box(cx - 1, 14, z, cx + 1, 14, z, 'bone_block[axis=z]')
            if z % 2:
                b.set(cx, 15, z, 'bone_block[axis=y]')
    # The skull looks at whoever comes in
    sz = cz - 19
    b.box(cx - 4, 1, sz - 2, cx + 4, 8, sz + 3, 'bone_block[axis=y]')
    b.box(cx - 3, 9, sz - 1, cx + 3, 9, sz + 2, 'bone_block[axis=y]')
    for side in (-1, 1):
        b.box(cx + side * 3, 5, sz + 1, cx + side * 1, 7, sz + 3, 'air')
        b.set(cx + side * 2, 5, sz + 1, 'soul_lantern[hanging=false]')
        b.set(cx + side * 4, 8, sz + 3, 'air')
    b.box(cx, 3, sz + 2, cx, 4, sz + 3, 'air')
    b.box(cx - 3, 2, sz + 3, cx + 3, 2, sz + 3, 'air')
    for x in range(cx - 3, cx + 4, 2):
        b.set(x, 2, sz + 3, 'quartz_block')
    for x, z, a in b.around(18, 9, .55):
        b.heap(x, z, b.rng.choice((1.3, 2.2)), {'bone_block[axis=y]': 3, 'bone_block[axis=x]': 2, 'gravel': 1, 'air': 1})
    b.scatter(19, {'skeleton_skull[rotation=2]': 2, 'skeleton_skull[rotation=11]': 2, 'bone_block[axis=x]': 1, 'dead_bush': 3}, .035, inner=6)
    for x, z, a in b.around(16, 5, .9):
        b.set(x, 1, z, 'soul_campfire[lit=true]')
    b.stand(cx, 1, cz, 'colossus')


@site('antlered_arena', (43, 16, 43), ['antlered'], ['flower_forest', 'cherry_grove', 'old_growth_birch_forest', 'birch_forest'], 5, 'arenas')
def antlered_arena(b):
    """A holy place in the woods: standing stones, flowers, and antlers on a totem."""
    cx, cz = b.c
    b.clear(20, 16)
    b.disc(20, 0, {'grass_block': 6, 'moss_block': 3, 'mossy_cobblestone': 1}, ragged=2)
    b.disc(12.5, 0, {'mossy_cobblestone': 4, 'moss_block': 4, 'mossy_stone_bricks': 2, 'cobblestone': 1})
    b.disc(8.5, 0, {'calcite': 3, 'moss_block': 2, 'mossy_stone_bricks': 1}, inner=7.2)
    for x, z, a in b.around(8, 4):
        for s in range(9, 19):
            b.set(cx + s * math.sin(a), 0, cz - s * math.cos(a), {'mossy_cobblestone': 2, 'mossy_stone_bricks': 2, 'dirt_path': 2})
    stone = {'mossy_cobblestone': 4, 'mossy_stone_bricks': 3, 'stone': 2, 'andesite': 1}
    points = list(b.around(14.5, 10, .31))
    for i, (x, z, a) in enumerate(points):  # the stones, some with a stone across
        h = (6, 6, 3, 5, 6, 6, 4, 6, 6, 2)[i]
        for dx in (0, 1):
            for dz in (0, 1):
                b.pillar(x + dx, z + dz, h - (b.rng.random() < .2 and h < 6), stone)
        if i in (0, 4, 7):
            x2, z2 = points[i + 1][:2]
            for s in range(21):
                for dx in (0, 1):
                    for dz in (0, 1):
                        b.set(x + (x2 - x) * s / 20 + dx, 7, z + (z2 - z) * s / 20 + dz, stone)
        b.set(x, h + 1 + (i in (0, 1, 4, 5, 7, 8)), z, 'moss_carpet', keep=True)
    # The totem with its antlers
    b.disc(2.6, 1, 'mossy_stone_bricks', x=cx, z=cz - 9)
    b.pillar(cx, cz - 9, 6, 'stripped_oak_log[axis=y]', 'carved_pumpkin[facing=south]', y=2)
    for side in (-1, 1):
        for x, y in ((1, 8), (2, 8), (2, 9), (3, 9), (3, 10), (3, 11), (4, 10), (5, 10), (5, 11), (5, 12), (2, 10)):
            b.set(cx + side * x, y, cz - 9, 'oak_fence')
        b.set(cx + side * 3, 8, cz - 9, 'lantern[hanging=true]')
        b.set(cx + side * 2, 2, cz - 8, 'candle[candles=3,lit=true]')
    b.disc(2.3, 0, 'water[level=0]', x=cx, z=cz)
    b.disc(3.4, 0, 'mossy_cobblestone', inner=2.3, x=cx, z=cz)
    b.set(cx, 0, cz, 'sea_lantern')
    flowers = {'allium': 2, 'azure_bluet': 3, 'oxeye_daisy': 3, 'cornflower': 2, 'lily_of_the_valley': 2, 'short_grass': 8, 'fern': 3,
               'pink_petals[facing=north,flower_amount=3]': 4}
    for x in range(b.w):
        for z in range(b.d):
            if b.get(x, 0, z) in ('grass_block', 'moss_block') and not b.solid(x, 1, z) and b.rng.random() < .3:
                b.set(x, 1, z, flowers)
    b.scatter(13, 'moss_carpet', .1, inner=4)
    b.stand(cx, 1, cz + 5, 'antlered')


# ---------------------------------------------------------------- camps and altars

@site('golem_altar', (25, 14, 25), ['golem'],
      ['windswept_hills', 'windswept_gravelly_hills', 'stony_peaks', 'meadow', 'forest', 'plains', 'taiga', 'grove', 'savanna_plateau', 'stony_shore'], 3, weight=3)
def golem_altar(b):
    """Steps, broken pillars, and a heap of stones in the middle that is not one."""
    cx, cz = b.c
    b.clear(12, 14)
    stone = {'stone_bricks': 5, 'mossy_stone_bricks': 4, 'cracked_stone_bricks': 3, 'mossy_cobblestone': 2}
    b.disc(12, 0, {**stone, 'gravel': 2, 'stone': 2}, ragged=1.5)
    b.disc(8.5, 1, stone)
    b.disc(8.5, 1, 'stone_brick_slab[type=bottom]', inner=7.5)
    b.disc(6, 1, {'polished_andesite': 3, 'andesite': 1}, inner=4.9)
    b.disc(2.5, 1, 'chiseled_stone_bricks', inner=1.4)
    b.disc(1.4, 1, 'polished_andesite')
    for x, z, a in b.around(5.5, 4, math.pi / 4):
        b.set(x, 1, z, 'copper_block')
    for i, (x, z, a) in enumerate(b.around(10, 8, math.pi / 8)):
        h = b.rng.choice((2, 4, 6, 7, 7))
        b.pillar(x, z, h, {'stone_bricks': 3, 'mossy_stone_bricks': 3, 'cracked_stone_bricks': 1}, 'chiseled_stone_bricks' if h > 5 else 'stone_brick_wall')
        if h > 5:
            b.set(x, h + 2, z, 'campfire[lit=true]')
        else:
            b.set(x + b.rng.choice((-1, 1)), 1, z, 'stone_brick_slab[type=bottom]', keep=True)
    b.box(cx - 2, 2, cz - 8, cx + 2, 2, cz - 8, 'stone_bricks')  # the offerings
    b.chest(cx, 3, cz - 8, 'minecraft:chests/simple_dungeon')
    for x in (cx - 2, cx + 2):
        b.set(x, 3, cz - 8, 'candle[candles=3,lit=true]')
    b.scatter(11, {'moss_carpet': 4, 'stone_button[face=floor]': 2, 'cobblestone_slab[type=bottom]': 1}, .06, inner=8.6)
    b.stand(cx, 2, cz, 'golem')


@site('troll_camp', (31, 12, 31), ['troll', 'goblin'],
      ['forest', 'birch_forest', 'dark_forest', 'taiga', 'old_growth_pine_taiga', 'old_growth_spruce_taiga', 'snowy_taiga', 'windswept_forest', 'windswept_hills', 'swamp'], 3, weight=4)
def troll_camp(b):
    """Two or three trolls around their fire, and now and then a pack of goblins with them."""
    cx, cz = b.c
    b.clear(15, 12)
    b.disc(15, 0, {'packed_mud': 5, 'gravel': 3, 'dirt_path': 4, 'cobblestone': 1, 'brown_terracotta': 1}, ragged=3)
    b.disc(3.4, 1, {'cobblestone': 3, 'mossy_cobblestone': 2, 'stone': 2}, inner=2.3)  # the fire, and what is for dinner
    b.disc(2.3, 0, 'netherrack')
    b.disc(1.5, 1, 'campfire[lit=true]')
    for x in (cx - 3, cx + 3):
        b.pillar(x, cz, 4, 'spruce_log[axis=y]')
    b.box(cx - 3, 5, cz, cx + 3, 5, cz, 'stripped_spruce_log[axis=x]')
    b.set(cx, 4, cz, 'iron_chain[axis=y]')
    b.box(cx - 1, 3, cz, cx + 1, 3, cz, 'mutton_block' if False else 'brown_mushroom_block')
    for x, z, a in ((cx, 4, 0), (4, cz + 3, 1), (26, cz + 2, 2)):  # huts of trunks and hides
        for s in range(-4, 5):
            for k in range(5):
                i, j = (s, k - 2) if a == 0 else ((k - 2 if a == 1 else 2 - k), s)
                if abs(s) in (0, 4) or k == 0:
                    b.set(x + i, 1 + k, z + j, 'spruce_log[axis=y]')
                else:
                    b.set(x + i, 1 + k, z + j, {'brown_wool': 5, 'spruce_planks': 2, 'brown_terracotta': 2, 'cobweb': 1})
        for s in range(-2, 3):
            i, j = (s, 2) if a == 0 else ((2 if a == 1 else -2), s)
            b.set(x + i, 1, z + j, {'hay_block[axis=x]': 2, 'brown_carpet': 3}, keep=True)
    for x, z in ((7, 7), (24, 7), (8, 25), (22, 25)):
        b.heap(x, z, 1.7, {'bone_block[axis=x]': 3, 'bone_block[axis=y]': 3, 'mossy_cobblestone': 2, 'cobblestone': 2})
        b.set(x, 3, z, 'skeleton_skull[rotation=9]')
    for x in (cx - 3, cx + 3):  # the way in
        b.pillar(x, 28, 5, 'spruce_log[axis=y]', 'skeleton_skull[rotation=0]')
        b.set(x, 3, 29, 'wall_torch[facing=south]')
    for x, z in ((11, 22), (20, 21), (21, 9)):
        b.set(x, 1, z, 'spruce_log[axis=x]')
        b.set(x + 1, 1, z, 'spruce_log[axis=x]')
    b.set(9, 1, 14, 'cauldron')
    b.set(20, 1, 12, 'barrel[facing=up]')
    b.chest(21, 1, 12, 'minecraft:chests/simple_dungeon', 'barrel[facing=up]')
    b.scatter(13, {'bone_block[axis=z]': 1, 'brown_mushroom': 2, 'skeleton_skull[rotation=4]': 1, 'cobblestone_slab[type=bottom]': 2}, .02, inner=5)
    b.stand(cx - 5, 1, cz - 4, 'troll')
    b.stand(cx + 5, 1, cz + 4, 'troll')
    b.stand(cx - 5, 1, cz + 6, 'troll', 'maybe')
    for x, z in ((cx + 6, cz - 5), (cx + 8, cz - 4), (cx + 7, cz - 7), (cx + 5, cz - 7)):
        b.stand(x, 1, z, 'goblin', 'pack')


@site('bandit_camp', (31, 13, 31), ['chief', 'bandit'],
      ['plains', 'sunflower_plains', 'savanna', 'savanna_plateau', 'forest', 'birch_forest', 'sparse_jungle', 'desert', 'wooded_badlands', 'taiga'], 3, weight=3)
def bandit_camp(b):
    """Tents behind a fence of stakes, and a tower to look out from."""
    cx, cz = b.c
    b.clear(15, 13)
    b.disc(15, 0, {'dirt_path': 6, 'gravel': 3, 'packed_mud': 2, 'brown_terracotta': 1}, ragged=2)
    for i, (x, z, a) in enumerate(b.around(14, 62)):  # stakes
        if abs(math.sin(a / 2 - math.pi / 2)) > .13 and b.rng.random() < .93:
            b.pillar(x, z, 2 + i % 2, 'spruce_log[axis=y]')
            b.set(x, 3 + i % 2, z, {'spruce_fence': 1, 'air': 2})
    b.disc(1.5, 1, 'cobblestone_slab[type=bottom]', inner=.5)
    b.set(cx, 1, cz, 'campfire[lit=true]')
    for x, z, along, wool in ((7, 10, 'z', 'red_wool'), (23, 11, 'z', 'brown_wool'), (9, 22, 'x', 'white_wool'), (21, 23, 'x', 'gray_wool')):
        for s in range(-3, 4):  # tents
            for k in range(-2, 3):
                y = 3 - abs(k)
                i, j = (k, s) if along == 'z' else (s, k)
                b.set(x + i, y, z + j, wool)
                for under in range(1, y):
                    b.set(x + i, under, z + j, 'air' if abs(s) < 3 or k else 'spruce_fence')
        b.set(x, 1, z, 'hay_block[axis=x]')
    tx, tz = cx, 5  # the tower
    for x in (tx - 2, tx + 2):
        for z in (tz - 2, tz + 2):
            b.pillar(x, z, 7, 'spruce_log[axis=y]')
            b.box(x, 9, z, x, 10, z, 'spruce_fence')
    b.box(tx - 2, 8, tz - 2, tx + 2, 8, tz + 2, 'spruce_planks')
    for s in range(-1, 2):
        for x, z in ((tx + s, tz - 2), (tx + s, tz + 2), (tx - 2, tz + s), (tx + 2, tz + s)):
            b.set(x, 9, z, 'spruce_fence')
    b.box(tx - 3, 11, tz - 3, tx + 3, 11, tz + 3, 'spruce_slab[type=bottom]')
    b.box(tx, 1, tz + 1, tx, 8, tz + 1, 'ladder[facing=south]')
    b.box(tx, 1, tz, tx, 7, tz, 'spruce_log[axis=y]')
    b.set(tx - 1, 9, tz - 1, 'lantern[hanging=false]')
    b.set(tx, 7, tz + 3, 'black_wall_banner[facing=south]')
    for x, z in ((cx - 3, cz + 2), (cx + 3, cz - 2), (cx + 2, cz + 3)):
        b.set(x, 1, z, 'spruce_stairs[facing=west]')
    b.box(24, 1, 17, 25, 1, 18, 'barrel[facing=up]')
    b.chest(25, 1, 17, 'minecraft:chests/simple_dungeon', 'barrel[facing=up]')
    b.chest(7, 1, 9, 'minecraft:chests/simple_dungeon')
    b.pillar(5, 16, 1, 'hay_block[axis=y]', 'target')
    b.set(12, 1, 24, 'anvil[facing=north]')
    b.set(18, 1, 7, 'grindstone[face=floor,facing=north]')
    b.stand(cx - 4, 1, cz + 4, 'chief')
    for x, z in ((cx + 4, cz + 3), (cx - 5, cz - 3), (cx + 5, cz - 3)):
        b.stand(x, 1, z, 'bandit')
    b.stand(cx, 1, cz + 9, 'bandit', 'maybe')


@site('minotaur_maze', (41, 10, 41), ['minotaur'], ['plains', 'savanna', 'desert', 'badlands', 'wooded_badlands', 'sparse_jungle', 'jungle', 'stony_peaks'], 3, weight=2)
def minotaur_maze(b):
    """Broken walls to run around, and for him to run into."""
    cell, count = 5, 8  # one wall and a way of 4, which is as wide as he is
    b.box(0, 1, 0, 40, 9, 40, 'air')
    b.box(0, 0, 0, 40, 0, 40, {'gravel': 3, 'stone_bricks': 3, 'mossy_stone_bricks': 3, 'cobblestone': 2, 'packed_mud': 2})
    wall = {'stone_bricks': 5, 'mossy_stone_bricks': 4, 'cracked_stone_bricks': 3, 'mossy_cobblestone': 1}
    middle = {(x, z) for x in (3, 4) for z in (3, 4)}
    seen, way, open_ = {(0, 0)}, [(0, 0)], set()
    while way:
        x, z = way[-1]
        near = [(x + i, z + j) for i, j in ((1, 0), (-1, 0), (0, 1), (0, -1)) if 0 <= x + i < count and 0 <= z + j < count and (x + i, z + j) not in seen]
        if near:
            way.append(b.rng.choice(near))
            seen.add(way[-1])
            open_.add(frozenset(way[-2:]))
        else:
            way.pop()
    every = [frozenset(((x, z), (x + i, z + j))) for x in range(count) for z in range(count) for i, j in ((1, 0), (0, 1)) if x + i < count and z + j < count]
    for pair in every:
        x, z = min(pair)
        x2, z2 = max(pair)
        if pair in open_ or pair <= middle or b.rng.random() < .22:  # more than one way
            continue
        if x2 > x:
            b.wall(x2 * cell, z * cell, x2 * cell, z * cell + cell, 5, wall, ruin=1.8)
        else:
            b.wall(x * cell, z2 * cell, x * cell + cell, z2 * cell, 5, wall, ruin=1.8)
    for x1, z1, x2, z2 in ((0, 0, 40, 0), (0, 40, 40, 40), (0, 0, 0, 40), (40, 0, 40, 40)):
        b.wall(x1, z1, x2, z2, 6, wall, ruin=2)
    for x in (0, 40):
        for z in (0, 40):
            b.pillar(x, z, 7, wall, 'chiseled_stone_bricks')
    b.box(1, 1, 0, 4, 4, 0, 'air')  # two ways in
    b.box(36, 1, 40, 39, 4, 40, 'air')
    cx, cz = b.c
    b.disc(3, 0, {'polished_andesite': 3, 'red_terracotta': 2})
    for x, z in ((16, 16), (24, 16), (16, 24), (24, 24)):
        b.pillar(x, z, 3, 'stone_brick_wall', 'campfire[lit=true]')
    b.chest(cx, 1, cz - 3, 'minecraft:chests/simple_dungeon')
    b.scatter(28, {'bone_block[axis=x]': 1, 'skeleton_skull[rotation=6]': 1, 'moss_carpet': 5, 'cobweb': 1}, .025)
    b.stand(cx, 1, cz, 'minotaur')


@site('cyclops_fold', (33, 14, 33), ['cyclops'], ['windswept_hills', 'windswept_gravelly_hills', 'windswept_savanna', 'meadow', 'savanna', 'plains', 'grove', 'stony_shore'], 3, weight=2)
def cyclops_fold(b):
    """A pen for its sheep, and a house of boulders that is too big for anyone else."""
    cx, cz = b.c
    b.clear(16, 14)
    b.disc(16, 0, {'gravel': 2, 'dirt_path': 4, 'packed_mud': 3, 'cobblestone': 2}, ragged=3)
    rock = {'cobblestone': 4, 'mossy_cobblestone': 3, 'andesite': 3, 'stone': 3}
    for x in range(5, 28):  # the house
        for z in range(1, 13):
            for y in range(1, 12):
                out = math.hypot((x - cx) / 11, (z - 7) / 6, y / 11)
                if .8 < out <= 1:
                    b.set(x, y, z, rock)
    b.box(cx - 3, 1, 9, cx + 3, 7, 14, 'air')
    b.box(cx - 4, 8, 11, cx + 4, 8, 12, 'stone')
    for x in (cx - 4, cx + 4):
        b.box(x, 1, 11, x, 7, 12, 'stone')
    b.box(cx - 2, 1, 5, cx + 2, 1, 6, 'hay_block[axis=x]')
    b.set(cx - 6, 1, 7, 'campfire[lit=true]')
    b.chest(cx + 6, 1, 6, 'minecraft:chests/simple_dungeon', 'barrel[facing=up]')
    for x, z, a in b.around(8, 30):  # the pen
        b.set(x + 5, 1, z + 9, {'cobblestone_wall': 4, 'mossy_cobblestone_wall': 3})
    b.box(cx - 4, 1, cz + 7, cx - 3, 1, cz + 11, 'air')
    b.disc(6.5, 0, {'grass_block': 4, 'coarse_dirt': 1}, x=cx + 5, z=cz + 9)
    for x, z in ((6, 18), (25, 15), (8, 26)):
        b.heap(x, z, 2.3, rock)
    b.pillar(9, 21, 1, 'stripped_oak_log[axis=y]')  # its table
    b.pillar(13, 21, 1, 'stripped_oak_log[axis=y]')
    b.box(8, 2, 20, 14, 2, 22, 'oak_slab[type=bottom]')
    b.scatter(14, {'bone_block[axis=x]': 1, 'white_carpet': 2, 'cobblestone_slab[type=bottom]': 2}, .02)
    b.stand(cx, 1, cz, 'cyclops')


@site('hag_hut', (19, 14, 19), ['hag'], ['swamp', 'mangrove_swamp'], 3, weight=3)
def hag_hut(b):
    """A crooked house with a kettle in front of it."""
    cx, cz = b.c
    b.clear(9, 14)
    b.disc(9, 0, {'mud': 2, 'packed_mud': 4, 'gravel': 2, 'mossy_cobblestone': 2}, ragged=2)
    for x in (5, 13):
        for z in (2, 9):
            b.pillar(x, z, 6, 'dark_oak_log[axis=y]')
    b.box(5, 1, 2, 13, 1, 9, 'spruce_planks')
    for y in range(2, 6):
        for x in range(6, 13):
            b.set(x, y, 2, {'spruce_planks': 4, 'dark_oak_planks': 2, 'mossy_cobblestone': 1}); b.set(x, y, 9, {'spruce_planks': 4, 'dark_oak_planks': 2})
        for z in range(3, 9):
            b.set(5, y, z, {'spruce_planks': 4, 'dark_oak_planks': 2}); b.set(13, y, z, {'spruce_planks': 4, 'dark_oak_planks': 2})
    b.box(8, 2, 9, 9, 4, 9, 'air')
    b.box(8, 1, 10, 9, 1, 10, 'spruce_stairs[facing=north]')
    b.box(11, 3, 9, 11, 4, 9, 'purple_stained_glass')
    b.box(5, 3, 5, 5, 4, 6, 'purple_stained_glass')
    for k in range(6):  # the roof leans to one side
        for z in range(1, 11):
            b.set(4 + k + (k > 3), 6 + k, z, 'dark_oak_stairs[facing=east]')
            b.set(14 - k, 6 + k, z, 'dark_oak_stairs[facing=west]')
    b.box(10, 11, 1, 10, 11, 10, 'dark_oak_slab[type=bottom]')
    for z in (2, 9):
        for k in range(5):
            b.box(6 + k, 6 + k, z, 12 - k, 6 + k, z, 'spruce_planks')
    b.set(7, 2, 4, 'brewing_stand'); b.set(11, 2, 4, 'crafting_table'); b.set(12, 2, 7, 'bookshelf')
    b.chest(12, 2, 3, 'minecraft:chests/simple_dungeon')
    b.set(9, 5, 5, 'lantern[hanging=true]')
    b.set(cx - 3, 1, 14, 'campfire[lit=true]'); b.set(cx - 3, 2, 14, 'water_cauldron[level=3]')
    for x, z in ((3, 12), (15, 13), (4, 16), (14, 4)):
        b.set(x, 1, z, {'red_mushroom': 1, 'brown_mushroom': 1, 'dead_bush': 1}, keep=True)
    b.pillar(14, 15, 2, 'dark_oak_fence', 'skeleton_skull[rotation=7]')
    b.pillar(3, 9, 3, 'dark_oak_fence', 'soul_lantern[hanging=false]')
    b.stand(cx + 1, 1, 14, 'hag')


# ---------------------------------------------------------------- files

def nbt(value):
    """(type, bytes) of a value: int, Double, str, list and dict."""
    if isinstance(value, bool):
        return 1, struct.pack('>b', value)
    if isinstance(value, int):
        return 3, struct.pack('>i', value)
    if isinstance(value, float):
        return 6, struct.pack('>d', value)
    if isinstance(value, str):
        data = value.encode()
        return 8, struct.pack('>H', len(data)) + data
    if isinstance(value, (list, tuple)):
        parts = [nbt(entry) for entry in value]
        kind = parts[0][0] if parts else 0
        return 9, struct.pack('>bi', kind, len(parts)) + b''.join(data for _, data in parts)
    out = io.BytesIO()
    for key, entry in value.items():
        kind, data = nbt(entry)
        out.write(struct.pack('>b', kind) + nbt(key)[1] + data)
    return 10, out.getvalue() + b'\0'


@cache
def drawn(name):
    spec = SITES[name]
    b = Build(spec['size'], name)
    spec['draw'](b)
    return b


def template(name):
    """The blocks of a site as a structure file."""
    b, spec = drawn(name), SITES[name]
    palette, states, blocks = {}, [], []
    for (x, y, z), block in sorted(b.connected().items(), key=lambda entry: (entry[0][1], entry[0][0], entry[0][2])):
        if block not in palette:
            palette[block] = len(states)
            kind, _, rest = block.partition('[')
            states.append({'Name': f'minecraft:{kind}', **({'Properties': dict(p.split('=') for p in rest[:-1].split(','))} if rest else {})})
        entry = {'pos': [x, y, z], 'state': palette[block]}
        if (x, y, z) in b.nbt:
            entry['nbt'] = b.nbt[x, y, z]
        blocks.append(entry)
    cx, cz = b.c
    markers = [(cx + .5, 1.0, cz + .5, ['mobs.site', f'mobs.site_{name}']), *b.stands]
    entities = [{'pos': [float(x), float(y), float(z)], 'blockPos': [int(x), int(y), int(z)], 'nbt': {'id': 'minecraft:marker', 'Tags': tags}}
                for x, y, z, tags in markers]
    _, data = nbt({'DataVersion': DATA_VERSION, 'size': list(spec['size']), 'palette': states, 'blocks': blocks, 'entities': entities})
    out = io.BytesIO()
    with gzip.GzipFile(fileobj=out, mode='wb', mtime=0) as file:
        file.write(b'\x0a\0\0' + data)
    return out.getvalue()


def worldgen():
    """What tells the game where to put them, as {path: bytes}."""
    files = {}

    def add(path, value):
        files[f'data/mobs/{path}.json'] = (json.dumps(value, indent=2) + '\n').encode()
    for name, spec in SITES.items():
        files[f'data/mobs/structure/{name}.nbt'] = template(name)
        add(f'worldgen/template_pool/{name}', {'fallback': 'minecraft:empty', 'elements': [{'weight': 1, 'element': {
            'element_type': 'minecraft:single_pool_element', 'location': f'mobs:{name}', 'processors': 'minecraft:empty', 'projection': 'rigid'}}]})
        add(f'tags/worldgen/structure/{name}', {'values': [f'mobs:{name}']})  # for the commands that find them
        add(f'worldgen/structure/{name}', {
            'type': 'minecraft:jigsaw', 'biomes': [f'minecraft:{biome}' for biome in spec['biomes']], 'step': 'surface_structures',
            'spawn_overrides': {'monster': {'bounding_box': 'piece', 'spawns': []}},  # only ours
            'terrain_adaptation': 'none' if spec['deep'] else 'beard_thin', 'start_pool': f'mobs:{name}', 'size': 1,
            'start_height': {'absolute': -spec['deep']}, 'project_start_to_heightmap': 'WORLD_SURFACE_WG',
            'max_distance_from_center': 80, 'use_expansion_hack': False, 'liquid_settings': 'ignore_waterlogging'})
    for kind, spread in SPREAD.items():
        other, chunks = spread['not_near']
        add(f'worldgen/structure_set/{kind}', {
            'structures': [{'structure': f'mobs:{name}', 'weight': spec['weight']} for name, spec in SITES.items() if spec['kind'] == kind],
            'placement': {'type': 'minecraft:random_spread', 'spacing': spread['spacing'], 'separation': spread['separation'],
                          'salt': spread['salt'], 'exclusion_zone': {'other_set': other, 'chunk_count': chunks}}})
    return files

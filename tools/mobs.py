#!/usr/bin/env python3
"""Build the mobs datapack: knights, trolls and other monsters, with the NPC engine NpcsMC (Phantom) that moves them.

  python tools/mobs.py                     build every version
  python tools/mobs.py --version 26.4.1    build one version (repeatable)
  python tools/mobs.py --check             check everything, write nothing
  python tools/mobs.py --scripts FOLDER    first compile addons/mobs/scripts and update the engine, with the
                                           NpcsMC project in FOLDER

Models and animations are in addons/mobs/models (open them in Blockbench), health, damage and so on in
addons/mobs/settings.json. The ZIPs go to addons/mobs/versions/. build_pack.py adds the looks to the resource pack.
"""
from __future__ import annotations

import hashlib
import json
import shutil
import subprocess
import sys
import tempfile
from functools import cache
from pathlib import Path
from zipfile import ZipFile

from addon import NEW_LOOT_KEYS, Addon, rename_loot_keys, run
from bbmodel import Blockbench
from config import ROOT, at_least
from pack_files import to_json, write_zip
from structures import SITES, worldgen


class Mobs(Addon):
    versions = ('26.1', '26.1.1', '26.1.2', '26.2', '26.3', '26.4', '26.4.1')  # those of the engine

    def looks(self, version):
        return resource_files() if version in self.versions else {}


ADDON = Mobs(ROOT / 'addons/mobs', 'Mobs_Datapack', 'Mobs')
MODELS, TEXTURES, SCRIPTS = (ADDON.folder / name for name in ('models', 'textures', 'scripts'))
COMPILED = ADDON.folder / 'compiled'  # the scripts as functions, so that building does not need the compiler
ENGINE = ADDON.folder / 'engine.zip'  # the engine and its standard library, so that players need no other datapack
SETTINGS = json.loads((ADDON.folder / 'settings.json').read_text(encoding='utf-8'))

LEAD = 'hips'  # the part that stands for the whole model
STEP = {'idle': 5}  # ticks between two poses, the game moves the parts in between
ENTER = 4  # ticks to get from one animation into the next
GAITS = ('idle', 'walk', 'run')
HITS = ('_hit', '/jump', '/throw_rock', '/throw_stone', '/coin', '/loose', '/throw', '/lob', '/spit', '/web', '/wail')  # what ends the aiming in the timeline of a move
DODGE = 4  # ticks before that, a mob does not turn any more: time to step aside
MODELLED = {name: mob for name, mob in SETTINGS.items() if 'size' in mob}  # with a Blockbench model, the others have a skin

# How the knight holds the shield in front of it
SHIELD_UP = {'rotation': [72, 0, 4], 'translation': [-3.5, 6.5, 4.5], 'scale': [.95, .95, .95]}


# How it hangs off the arm after an axe hit it, and how the knight lifts its sword before a blow
SHIELD_OFF = {'rotation': [20, -60, 70], 'translation': [6, -3, 1.5], 'scale': [.95, .95, .95]}
SWORD_UP = {'rotation': [88, 90, 0], 'translation': [0, -1, 0.2], 'scale': [.95, .95, .95]}


def numbers(values):
    return '[' + ','.join(f'{round(v, 4) + 0:g}f' for v in values) + ']'


def transformation(pose):
    place, turned, scale = pose
    return (f'{{translation:{numbers(place)},left_rotation:{numbers(turned)},'
            f'right_rotation:[0f,0f,0f,1f],scale:{numbers([scale] * 3)}}}')


def height(mob, animation=None):
    """Passengers sit on top of the hitbox. A player's is 1.8 blocks high. Some walk below the ground and have no hitbox there, see more/no_body"""
    return round(1.8 * (0.0625 if animation in mob.get('below', ()) else mob['hitbox']), 4)


def snbt(value):
    """Text for a command: like JSON, but names without quotes."""
    if isinstance(value, dict):
        return '{' + ','.join(f'{json.dumps(k) if ":" in k else k}:{snbt(v)}' for k, v in value.items()) + '}'
    return json.dumps(value, ensure_ascii=False)


def sound(entry, source='@a'):
    name, volume, pitch = entry
    return f'playsound minecraft:{name} hostile {source} ~ ~ ~ {volume} {pitch}'


def written(name, function):
    """Is there a function of that name in addons/mobs/datapack?"""
    return (ADDON.folder / f'datapack/data/mobs/function/{name}/{function}.mcfunction').is_file()


def model_functions(name, mob, model):
    """The functions that build the model of a mob and play its animations."""
    files, parts, ride, size = {}, model.parts, height(mob), mob['size']
    gaits = mob.get('gaits', GAITS)
    look = lambda animation, part, tick: transformation(model.pose(animation, part, tick / 20, height(mob, animation), size))

    rig = ['# As the new body, at it: one item display for each part']
    for number, part in enumerate(parts, 1):
        tags = ['mobs.part', 'mobs.new_part', f'mobs.of_{name}', f'mobs.is_{part}']
        tags += ['mobs.lead'] * (part == LEAD) + ['mobs.head'] * (part in mob.get('looks_with', ['head', 'jaw']))
        rig += [f'summon item_display ~ ~ ~ {{Tags:{json.dumps(tags)},teleport_duration:2,view_range:2f,'
                f'item:{{id:"minecraft:stick",count:1,components:{{"minecraft:item_model":"mobs:{name}/{part}"}}}},'
                f'transformation:{look("idle", part, 0)}}}',
                f'execute as @e[type=item_display,tag=mobs.new_part,distance=..3] run scoreboard players set @s mobs.part {number}',
                'execute as @e[type=item_display,tag=mobs.new_part,distance=..3] run function mobs:rig/join']
    files['rig'] = rig

    ticks = ['scoreboard players add @s mobs.time 1']
    for number, title in enumerate(model.animations, 1):
        length, loops = model.ticks(title), model.animations[title].get('loop') == 'loop'
        step = STEP.get(title, 2)
        if length % step:
            raise ValueError(f'{name}: {title} has to last a multiple of {step / 20} seconds')
        dies = title.startswith('death')
        enter = mob.get('enter', {}).get(title, ENTER)
        everyone = ('execute as @e[type=item_display,tag=mobs.part,distance=..8] if score @s mobs.id = #id mobs.id run function '
                    if dies else 'execute on passengers run function ')
        place = f'positioned ~ ~-{ride:g} ~ run ' if dies else 'run '

        def pose(path, tick, duration, before=None):
            lines = ['# As each part']
            for index, part in enumerate(parts, 1):
                new = look(title, part, tick)
                if before is None or new != look(title, part, before):
                    lines.append(f'execute if score @s mobs.part matches {index} run return run data merge entity @s '
                                 f'{{start_interpolation:0,interpolation_duration:{duration},transformation:{new}}}')
            if len(lines) == 1:
                return None  # nothing moves
            files[f'anim/{title}/{path}'] = lines
            return f'{everyone}mobs:{name}/anim/{title}/{path}'

        own = ['scoreboard players add @s mobs.time 1'] if dies else []
        if loops:
            own.append(f'execute if score @s mobs.time matches {length}.. run scoreboard players set @s mobs.time 0')
        events = model.events(title)
        if dies:
            own.append('execute if score @s mobs.time matches 1 run ' + pose('start', enter, enter))
            events = [(max(tick, 1), command) for tick, command in events]
        for tick in range(0 if loops else enter, length, step):
            call = pose(str(tick), tick + step, step, tick)
            if call:
                own.append(f'execute if score @s mobs.time matches {tick} run {call}')
        if not loops and not dies:
            own += [f'execute if score @s mobs.time matches {length}.. run tag @s remove mobs.locked',
                    f'execute if score @s mobs.time matches {length}.. run tag @s remove mobs.busy']
        own += [f'execute if score @s mobs.time matches {tick} {place}{command}' for tick, command in events]
        hits = [tick for tick, command in events if command.endswith(HITS)]
        if hits and not dies:
            own.append(f'execute if score @s mobs.time matches {max(hits[0] - DODGE, 3)} run tag @s add mobs.locked')
        files[f'anim/{title}/tick'] = own
        if dies:
            continue
        files[f'anim/{title}/play'] = [
            f'scoreboard players set @s mobs.anim {number}', 'scoreboard players set @s mobs.time 0', 'tag @s remove mobs.locked',
            *(['tag @s add mobs.busy'] if title not in gaits else []), pose('start', enter, enter)]
        ticks.append(f'execute if score @s mobs.anim matches {number} run return run function mobs:{name}/anim/{title}/tick')
    files['anim/tick'] = ticks
    numbers_of = {title: n for n, title in enumerate(model.animations, 1)}
    files['anim/stand'] = ['# What its legs do. 0 stands, 1 walks, 2 runs, and from 3 on the same for a mob that also crawls'] + (
        ['# It only walks below the ground. Above it stays as its last blow left it', 'execute unless entity @s[tag=mobs.gone] run return 0'] if set(gaits) & set(mob.get('below', ())) else []) + [
        f'execute if score @s mobs.gait matches {gait} unless score @s mobs.anim matches {numbers_of[title]} run function mobs:{name}/anim/{title}/play'
        for gait, title in enumerate(gaits)]
    deaths = [title for title in model.animations if title.startswith('death')]
    files['anim/fall'] = [f'execute if score @s mobs.anim matches {n} run function mobs:{name}/anim/{title}/tick' for n, title in enumerate(deaths, 1)]
    files['anim/fall_how'] = ['# One of its deaths', f'execute store result score @s mobs.anim run random value 1..{len(deaths)}' if len(deaths) > 1
                              else 'scoreboard players set @s mobs.anim 1']
    return files


def worn(mob):
    """What a mob with a skin wears, as the engine stores it. Each thing: item, its look, its armour texture."""
    items = []
    for slot, (item, look, armour, *more) in mob['wears'].items():
        parts = [f'"minecraft:item_model":"mobs:{look}"'] if look else []
        if slot == 'head':
            parts.append('"minecraft:equippable":{slot:"head"}')  # without armour texture, it shows its model
        if armour:
            parts.append(f'"minecraft:equippable":{{slot:"{slot}",asset_id:"{armour}"}}')
        parts += more
        items.append(f'{slot}:{{id:"minecraft:{item}",count:1,components:{{{",".join(parts)}}}}}')
    return '{' + ','.join(items) + '}'


def label(name, mob):
    """How many blocks above the ground its health bar floats."""
    return mob.get('bar', round(height(mob) + 0.45, 2))


def mob_functions(name, mob):
    """What every mob needs: to appear, to act each tick, and to die."""
    title = snbt({'text': mob['name'], 'color': 'white'})
    modelled = name in MODELLED
    files = {'summon': [
        f'# Usage: execute positioned 10 64 10 run function mobs:{name}/summon',
        f'function phantom:api/summon {{profile:"{mob["name"].replace(" ", "")}",speed:{mob["speed"]},health:{mob["health"]},reach:{mob["reach"]}}}',
        f'execute as @e[type=mannequin,tag=phantom_clone,distance=..2] if score @s phantom.id = #global phantom.uid_global run function mobs:{name}/init']}
    skin = {'texture': 'mobs:entity/empty'} if modelled else {
        'texture': f'mobs:entity/{name}', **({'cape': f'mobs:entity/{name}_cape'} if mob.get('cape') else {}), 'model': 'wide'}
    files['init'] = [
        '# As the new body.' + (' Nobody sees it, because its skin is empty: it is the hitbox, and the model rides on it' if modelled else ''),
        'tag @s add mobs.mob', f'tag @s add mobs.{name}', 'team join mobs.nameless @s', 'tag @s add phantom_unnoticed',
        f'data modify entity @s profile set value {snbt(skin)}',
        f'data merge entity @s {{Silent:1b,CustomName:{title},hide_description:1b}}',
        f'attribute @s scale base set {mob["hitbox"]}', f'attribute @s armor base set {mob.get("armor", 0)}',
        f'attribute @s knockback_resistance base set {mob.get("knockback_resistance", 0)}',
        # How high the health bar and the damage numbers of our other addons are, in hundredths of a block
        *(f'scoreboard players set @s {addon}.height {round(label(name, mob) * 100)}' for addon in ('health_bars', 'damage_numbers')),
        *(f'scoreboard players set @s mobs.{score} 0' for score in ('anim', 'time', 'red', 'hurt', 'state', 'rest')),
        'scoreboard players operation #new mobs.id = @s phantom.id',
        f'execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..2] if score @s phantom.id = #new mobs.id at @s run function mobs:{name}/driver']
    tick = ['# As a body, at it', 'scoreboard players operation #id mobs.id = @s mobs.id']
    if modelled:
        tick += ['execute on passengers if entity @s[tag=mobs.lead] run scoreboard players operation @s mobs.seen = #now mobs.time',
                 '# From the moment a blow comes down it does not turn any more, so you can step aside',
                 'execute unless entity @s[tag=mobs.locked] unless entity @s[tag=mobs.busy] rotated ~ 0 on passengers run function mobs:rig/turn',
                 'execute if entity @s[tag=mobs.busy,tag=!mobs.locked,tag=!mobs.beaming] on passengers run function mobs:rig/aim',
                 'execute unless entity @s[tag=mobs.locked] run tag @s remove mobs.kept',
                 'execute if entity @s[tag=mobs.locked] on passengers if entity @s[tag=mobs.lead] run function mobs:rig/keep']
    files['driver'] = [
        '# As what walks: an invisible mob of the engine. It is what hits, so its name is in the death message',
        'tag @s add mobs.driver', 'function mobs:rig/tough', f'data modify entity @s CustomName set value {title}',
        f'attribute @s knockback_resistance base set {mob.get("knockback_resistance", 0)}']
    if modelled:
        # Always inside the body: nothing can hurt it, so a hit that lands on it is lost
        files['driver'] += [f'attribute @s scale base set {mob.get("walks_as", round(min(mob["hitbox"], 1.6) * 0.8, 3))}', 'attribute @s step_height base set 1.1']
        files['init'] += ['scoreboard players add #next mobs.id 1', 'scoreboard players operation @s mobs.id = #next mobs.id',
                          'tag @s add mobs.new_mob', f'function mobs:{name}/rig', 'tag @s remove mobs.new_mob',
                          f'function mobs:rig/box {{width:{mob["box"][0] / 0.52:.4f},part:"chest"}}']
        # Tall and thin mobs have a second cube around the legs
        if 'legs' in mob:
            files['init'].append(f'function mobs:rig/box {{width:{mob["legs"][0] / 0.52:.4f},part:"legs"}}')
        tick += ['scoreboard players set #gone mobs.x 0', 'execute if entity @s[tag=mobs.gone] run scoreboard players set #gone mobs.x 1']
        for part, key in (('chest', 'box'), ('legs', 'legs')):
            if key in mob:
                tick.append('scoreboard players set #boxes mobs.x 0')
                tick.append(f'execute as @e[type=magma_cube,tag=mobs.box_{part},distance=..12] if score @s mobs.id = #id mobs.id run function mobs:rig/box_tick {{y:{mob[key][1]}}}')
                # It can be lost where the loaded world ends, and then nothing could hit this mob any more
                tick.append(f'execute if score #beat20 mobs.time matches 0 if score #boxes mobs.x matches 0 run function mobs:rig/box {{width:{mob[key][0] / 0.52:.4f},part:"{part}"}}')
    else:
        # The engine has no command yet to give an NPC items with a look of their own
        files['driver'].append(f'function mobs:{name}/dress')
        files['dress'] = ['# As the driver: puts on what it wears', 'function phantom:internal/npc/load', f'data modify storage phantom:ctx npc.equipment set value {worn(mob)}',
                            'function phantom:internal/npc/save', 'function phantom:internal/npc/find_body', 'function phantom:internal/inventory/wear']
    for value, amount in mob.get('set', {}).items():
        files['init'].append(f'function phantom:api/set {{name:"{value}",value:{amount}}}')
    files['init'] += [f'function phantom:api/drops {{carried:0.0,loot:["mobs:{name}"]}}']
    if written(name, 'born'):
        files['init'].append(f'function mobs:{name}/born')
    files['init'].append(f'function phantom:api/assign {{task:"mobs:{name}"}}')

    tick += ['execute store result score #hurt mobs.hurt run data get entity @s HurtTime',
             f'execute if score #hurt mobs.hurt > @s mobs.hurt run function mobs:{name}/hurt',
             'scoreboard players operation @s mobs.hurt = #hurt mobs.hurt']
    files['hurt'] = [sound(entry) for entry in mob['sounds']['hurt']]
    if modelled:
        files['hurt'].append('function mobs:rig/red')
        tick += ['execute if score @s mobs.red matches 1.. run scoreboard players remove @s mobs.red 1',
                 'execute if score @s mobs.red matches 1 run function mobs:rig/not_red']
    if mob['sounds'].get('ambient'):
        tick.append('execute if score #beat20 mobs.time matches 0 unless entity @s[tag=mobs.silent] if predicate '
                    '{condition:"random_chance",type:"random_chance",chance:0.1} run ' + sound(mob['sounds']['ambient']))
    if written(name, 'each_tick'):
        tick.append(f'function mobs:{name}/each_tick')
    if modelled:
        tick += ['execute if score #beat4 mobs.time matches 0 run function mobs:rig/gait',
                 *([f'execute if score #beat4 mobs.time matches 0 run function mobs:{name}/gait'] if written(name, 'gait') else []),
                 f'execute unless entity @s[tag=mobs.busy] unless entity @s[tag=mobs.still] run function mobs:{name}/anim/stand',
                 f'execute unless entity @s[tag=mobs.still] run function mobs:{name}/anim/tick']
        files['die'] = [
            '# As the first part of a model, in the moment its mob died', 'tag @s add mobs.dying', 'scoreboard players set @s mobs.time 0', f'function mobs:{name}/anim/fall_how',
            'scoreboard players operation #id mobs.id = @s mobs.id',
            'execute as @e[type=item_display,tag=mobs.part,distance=..4] if score @s mobs.id = #id mobs.id run function mobs:rig/let_go',
            f'summon experience_orb ~ ~-{height(mob):g} ~ {{Value:{mob["xp"]}}}',
            *([f'function mobs:{name}/died'] if written(name, 'died') else [])]
        files['dead'] = [
            '# The parts stay here and fall over', f'execute unless entity @s[tag=mobs.dying] run function mobs:{name}/die',
            'scoreboard players operation #id mobs.id = @s mobs.id', f'function mobs:{name}/anim/fall']
    files['tick'] = tick
    return files


def spawning():
    """Where the mobs appear by themselves, from "spawns" in settings.json: how often in which place.
    Those of structures.py appear in their arenas and camps instead."""
    at_sites = {mob for site in SITES.values() for mob in site['mobs']}
    alone = [name for name, mob in SETTINGS.items() if 'spawns' in mob or name in at_sites or name == 'hollow']  # for the Hollow see hollow/wild
    files = {'spawn/defaults': ['# Every mob appears by itself, except those somebody switched off'] + [
        f'execute unless score #{name} mobs.spawns matches 0..1 run scoreboard players set #{name} mobs.spawns 1' for name in alone]}
    for place in sorted({place for mob in SETTINGS.values() for place in mob.get('spawns', {})}):
        lines, total = [], 0
        for name, mob in SETTINGS.items():
            share = round(mob.get('spawns', {}).get(place, 0) * 10)  # tenths
            if share:
                lines.append(f'execute if score #pick mobs.x matches {total + 1}..{total + share} run return run function mobs:spawn/of/{name}')
                total += share
        files[f'spawn/in/{place}'] = ['# At the place where something appears: what?', f'execute store result score #pick mobs.x run random value 1..{total}', *lines]
    group = lambda name: f'function mobs:{name}/{"group" if written(name, "group") else "summon"}'
    for name in alone:
        mob = SETTINGS[name]
        if 'spawns' in mob:
            of = ['# At the place where it appears', f'execute unless score #{name} mobs.spawns matches 1 run return 0']
            if 'alone' in mob:
                of.append(f'execute if entity @e[type=mannequin,tag=mobs.{name},distance=..{mob["alone"]}] run return 0')
            files[f'spawn/of/{name}'] = of + [group(name)]
        files[f'spawn/{name}'] = [
            '# Switches on or off that it appears by itself', f'scoreboard players add #{name} mobs.spawns 1',
            f'execute if score #{name} mobs.spawns matches 2.. run scoreboard players set #{name} mobs.spawns 0',
            f'execute if score #{name} mobs.spawns matches 1 run tellraw @a {snbt({"text": "[Mobs] " + mob["name"] + ": appears by itself", "color": "green"})}',
            f'execute if score #{name} mobs.spawns matches 0 run tellraw @a {snbt({"text": "[Mobs] " + mob["name"] + ": only from eggs and commands", "color": "yellow"})}']
    # The arenas and camps
    files['site/stand'] = ['# As a place where a mob stands, at it']
    for name in sorted(at_sites):
        mob = SETTINGS[name]
        if mob.get('boss'):
            files[f'site/boss/{name}'] = [
                '# A boss appears in its arena', f'title @a[distance=..72] actionbar {snbt({"text": mob["name"] + " is near", "color": "dark_red"})}',
                'playsound minecraft:entity.wither.spawn hostile @a[distance=..72] ~ ~ ~ 4 0.5', f'function mobs:{name}/summon']
        files['site/stand'].append(f'execute if entity @s[tag=mobs.stand_{name}] if score #{name} mobs.spawns matches 1 run return run function mobs:'
                                   + (f'site/boss/{name}' if mob.get('boss') else f'{name}/summon'))
    files['site/returns'] = ['# As an arena or a camp that was just cleared: when do they come back?', 'scoreboard players operation @s mobs.when = #now mobs.time'] + [
        f'execute if entity @s[tag=mobs.site_{name}] run scoreboard players add @s mobs.when {site["returns"] * 24000}' for name, site in SITES.items()]
    for name, site in SITES.items():
        files[f'build/{name}'] = ['# Builds it here. The world also makes them by itself, where nobody has been yet', f'place structure mobs:{name} ~ ~ ~',
                                  f'tellraw @s {snbt({"text": "[Mobs] Built: " + name.replace("_", " "), "color": "green"})}']
    files.update(locating())
    return files


def locating():
    """A command for every arena and camp that says where the nearest one is, and one that lists them all.
    What you click on is a /trigger: the game asks "are you sure" before any other command."""
    say = lambda *parts: f'tellraw @s {snbt(["", {"text": "[Mobs] ", "color": "gray"}, *parts])}'
    files, menu = {}, {'arenas': [], 'camps': []}
    asked = ['# As a player who clicked on something in the chat', 'scoreboard players operation #find mobs.x = @s mobs.find', 'scoreboard players set @s mobs.find 0',
             'scoreboard players enable @s mobs.find', 'execute if score #find mobs.x matches 99 run return run function mobs:locate/go_on']
    for number, (name, site) in enumerate(SITES.items(), 1):
        short, boss = name.split('_')[0], site['kind'] == 'arenas'
        title = SETTINGS[site['mobs'][0]]['name'] if boss else name.replace('_', ' ').capitalize()
        color, deep = ('gold' if boss else 'yellow'), site['deep']
        command = f'/function mobs:locate/{short}'
        menu[site['kind']] += [{'text': '  '}, {'text': f'[{title}]', 'color': color, 'click_event': {'action': 'run_command', 'command': f'/trigger mobs.find set {number}'},
                                                'hover_event': {'action': 'show_text', 'value': {'text': command}}}]
        asked.append(f'execute if score #find mobs.x matches {number} run return run function mobs:locate/{short}')
        find = {'function': 'minecraft:exploration_map', 'type': 'minecraft:exploration_map', 'destination': f'mobs:{name}',  # 26.1 reads this as the tag, newer versions as the structure
                'decoration': 'minecraft:red_x', 'zoom': 0, 'search_radius': 100, 'skip_existing_chunks': False}
        files[f'locate/{short}'] = [
            '# As a player: where is the nearest one? A treasure map knows', 'execute unless entity @s[type=player] run return 0',
            f'execute at @s unless dimension minecraft:overworld run return run {say({"text": "They are all in the Overworld", "color": "red"})}',
            'data remove storage mobs: locate', 'kill @e[type=item_display,tag=mobs.finder]',
            'execute at @s run summon item_display ~ ~ ~ {Tags:["mobs.finder"],item:{id:"minecraft:map",count:1}}',
            f'execute as @e[type=item_display,tag=mobs.finder,limit=1] at @s run item modify entity @s contents {json.dumps(find, separators=(",", ":"))}',
            'data modify storage mobs: locate.at set from entity @e[type=item_display,tag=mobs.finder,limit=1] item.components."minecraft:map_decorations"."+"',
            'kill @e[type=item_display,tag=mobs.finder]',
            'execute unless data storage mobs: locate.at run return run ' + say(
                {'text': title, 'color': color}, {'text': ': none within reach. Look for this land: ' + ', '.join(site['biomes']).replace('_', ' '), 'color': 'red'}),
            'execute store result storage mobs: locate.x int 1 run data get storage mobs: locate.at.x',
            'execute store result storage mobs: locate.z int 1 run data get storage mobs: locate.at.z',
            f'execute store result storage mobs: locate.far int 1 at @s run locate structure mobs:{name}',
            'execute store result score @s mobs.find_x run data get storage mobs: locate.x', 'execute store result score @s mobs.find_z run data get storage mobs: locate.z',
            'scoreboard players enable @s mobs.find', f'function mobs:locate/{short}/say with storage mobs: locate']
        files[f'locate/{short}/say'] = ['# Macro: {x,z,far}', '$' + say(
            {'text': title, 'color': color}, {'text': ': $(far) blocks away, at $(x), $(z)' + (f', about {deep} blocks under the ground' if deep else '') + '  '},
            {'text': '[Go there]', 'color': 'green', 'click_event': {'action': 'run_command', 'command': '/trigger mobs.find set 99'},
             'hover_event': {'action': 'show_text', 'value': {'text': 'Takes you to the ground beside it'}}})]
    files['locate'] = ['# Everything that can be found, to click on', 'scoreboard players enable @s mobs.find', say({'text': 'Bosses:', 'bold': True}, *menu['arenas']),
                       say({'text': 'Camps:', 'bold': True}, *menu['camps'])]
    files['locate/asked'] = asked
    return files


@cache
def generated():
    """The functions that are made from settings.json and the Blockbench files as {path: bytes}."""
    files = {
        'each': ['# As the body of any mob, at it'] + [
            f'execute if entity @s[tag=mobs.{name}] run return run function mobs:{name}/tick' for name in SETTINGS],
        'dead': ['# As the first part of a model without a living mob below it: that one just died'] + [
            f'execute if entity @s[tag=mobs.of_{name}] run return run function mobs:{name}/dead' for name in MODELLED],
        'new_driver': ['# As the driver that the engine gave to the mob with the tag mobs.carried, at it: as in the beginning'] + [
            f'execute if entity @e[type=mannequin,tag=mobs.carried,tag=mobs.{name}] run return run function mobs:{name}/driver' for name in SETTINGS],
        'wake': ['# As the body of a mob that has nothing to do: its task begins again'] + [
            f'execute if entity @s[tag=mobs.{name}] run return run function phantom:api/assign {{task:"mobs:{name}"}}' for name in SETTINGS],
        'despawn/check': ['# As the body of any mob with nobody around, at it: does its kind despawn?'] + [
            f'execute if entity @s[tag=mobs.{name}] if score #{name} mobs.despawn matches 1 run return run function mobs:despawn/away' for name in SETTINGS],
        'despawn/all_on': ['# Every mob may despawn'] + [f'scoreboard players set #{name} mobs.despawn 1' for name in SETTINGS] + [
            'tellraw @a {"text":"[Mobs] All of them despawn when nobody is within 96 blocks","color":"yellow"}'],
        'despawn/all_off': ['# Every mob stays'] + [f'scoreboard players set #{name} mobs.despawn 0' for name in SETTINGS] + [
            'tellraw @a {"text":"[Mobs] None of them despawns","color":"green"}'],
        'despawn/defaults': ['# What settings.json says, for those nobody has switched yet'] + [
            f'execute unless score #{name} mobs.despawn matches 0..1 run scoreboard players set #{name} mobs.despawn {int(mob.get("despawns", False))}' for name, mob in SETTINGS.items()],
        'egg': ['# A marker from one of our spawn eggs: the mob appears here'] + [
            f'execute if entity @s[tag=mobs.spawn_{name}] run function mobs:{name}/{"group" if written(name, "group") else "summon"}' for name in SETTINGS] + ['kill @s'],
        'give': ['# The spawn eggs'] + [
            f'give @s {mob["egg"][0]}_spawn_egg[item_name={snbt({"text": mob["name"] + " Spawn Egg", "color": mob["egg"][1]})},'
            f'entity_data={{id:"minecraft:marker",Tags:["mobs.egg","mobs.spawn_{name}"]}}]' for name, mob in SETTINGS.items()] + ['function mobs:check_engine'],
        **spawning()}
    for name, mob in SETTINGS.items():
        files[f'despawn/{name}'] = [
            '# Switches it on or off', f'scoreboard players add #{name} mobs.despawn 1',
            f'execute if score #{name} mobs.despawn matches 2.. run scoreboard players set #{name} mobs.despawn 0',
            f'execute if score #{name} mobs.despawn matches 1 run tellraw @a {snbt({"text": "[Mobs] " + mob["name"] + ": despawns when nobody is within 96 blocks", "color": "yellow"})}',
            f'execute if score #{name} mobs.despawn matches 0 run tellraw @a {snbt({"text": "[Mobs] " + mob["name"] + ": stays", "color": "green"})}']
        own = mob_functions(name, mob)
        if name in MODELLED:
            own.update(model_functions(name, mob, Blockbench(MODELS / f'{name}.bbmodel')))
        files.update({f'{name}/{path}': lines for path, lines in own.items()})
    return {**{f'data/mobs/function/{path}.mcfunction': ('\n'.join(['# Generated by tools/mobs.py', *lines]) + '\n').encode()
               for path, lines in files.items()}, **worldgen()}


def fingerprint():
    """Changes whenever a script does."""
    text = ''.join(f'{file.name}\n{file.read_text(encoding="utf-8")}' for file in sorted(SCRIPTS.glob('*.phantom')))
    return hashlib.sha256(text.encode()).hexdigest() + '\n'


def compile_scripts(engine):
    """Translate the behaviour with the compiler of the engine."""
    compiler = engine / 'compiler/phantomc.py'
    if not compiler.is_file():
        raise ValueError(f'{compiler} does not exist. Give the folder of https://github.com/PANAGIVTHS/NpcsMC')
    with tempfile.TemporaryDirectory() as folder:
        pack = Path(folder) / 'mobs'  # the folder name becomes the namespace
        shutil.copytree(SCRIPTS, pack / 'scripts')
        done = subprocess.run([sys.executable, str(compiler.resolve()), str(pack)], capture_output=True, text=True)
        if done.returncode:
            raise ValueError(f'addons/mobs/scripts:\n{done.stdout}{done.stderr}')
        shutil.rmtree(COMPILED, ignore_errors=True)
        shutil.copytree(pack / 'data', COMPILED / 'data')
    # The scripts only work with the engine they were compiled for, so both are updated together
    write_zip(ENGINE, {file.relative_to(engine).as_posix(): file.read_bytes()
                       for file in sorted((engine / 'data').rglob('*')) if file.is_file()})
    (COMPILED / 'made_from.txt').write_text(fingerprint(), encoding='utf-8')


def compiled():
    """The behaviour as {path: bytes}."""
    made_from = COMPILED / 'made_from.txt'
    if not made_from.is_file() or made_from.read_text(encoding='utf-8') != fingerprint():
        raise ValueError('The scripts changed. Run: python tools/mobs.py --scripts PATH_TO_NPCSMC')
    return {file.relative_to(COMPILED).as_posix(): file.read_text(encoding='utf-8').encode()
            for file in sorted((COMPILED / 'data').rglob('*')) if file.is_file()}


def add(files, more):
    """Add the files of another datapack. Of a tag that both have, keep the values of both."""
    for path, data in more.items():
        if path in files and '/tags/' in path:
            first, second = (json.loads(content)['values'] for content in (files[path], data))
            data = to_json({'values': first + [value for value in second if value not in first]})
        elif path in files:
            raise ValueError(f'{path} is in the datapack twice')
        files[path] = data


def datapack(version):
    """The finished datapack as {path: bytes}."""
    words = {f'${name}_{key}'.upper(): value for name, mob in SETTINGS.items() for key, value in mob.items()
             if isinstance(value, (int, float))}
    files = ADDON.datapack(version, words)
    add(files, generated())
    if at_least(version, NEW_LOOT_KEYS):
        for path in [p for p in files if '/loot_table/' in p]:
            files[path] = to_json(rename_loot_keys(json.loads(files[path])))
    with ZipFile(ENGINE) as archive:
        everything = {name: archive.read(name) for name in archive.namelist()}  # first, so that it also loads first
    add(everything, compiled())
    add(everything, files)
    return everything


@cache
def resource_files():
    """What the normal resource pack needs: models, textures and armour."""
    files = {}

    def item(name, model, tints=None):
        files[f'assets/mobs/models/item/{name}.json'] = to_json(model)
        files[f'assets/mobs/items/{name}.json'] = to_json({'model': {
            'type': 'minecraft:model', 'model': f'mobs:item/{name}', **({'tints': tints} if tints else {})}})

    # What carries a thrown rock cannot be seen, and still breaks into stone
    item('nothing', {'textures': {'particle': 'minecraft:block/cobblestone'}, 'elements': []})
    for source in sorted(MODELS.glob('*.bbmodel')):
        name, model = source.stem, Blockbench(source)
        files.update({f'assets/mobs/textures/item/{file}': data for file, data in model.textures(name).items()})
        if name in MODELLED:
            for part in model.parts:
                item(f'{name}/{part}', model.model(part, f'mobs:item/{name}'),
                     [{'type': 'minecraft:custom_model_data', 'index': 0, 'default': 0xFFFFFF}])
            continue
        look = {**model.model(model.parts[0], f'mobs:item/{name}', tint=False), 'display': model.data.get('display', {})}
        item(name, look)
        if name == 'knight_shield':
            item(f'{name}_up', {**look, 'display': {**look['display'], 'thirdperson_lefthand': SHIELD_UP}})
            item(f'{name}_off', {**look, 'display': {**look['display'], 'thirdperson_lefthand': SHIELD_OFF}})
        if name == 'knight_sword':
            item(f'{name}_up', {**look, 'display': {**look['display'], 'thirdperson_righthand': SWORD_UP}})
    for source in sorted(TEXTURES.glob('*.png')):
        name, _, kind = source.stem.partition('_')
        target = {'armor': f'equipment/humanoid/{name}', 'leggings': f'equipment/humanoid_leggings/{name}'}.get(kind, source.stem)
        files[f'assets/mobs/textures/entity/{target}.png'] = source.read_bytes()
        if kind == 'armor':
            files[f'assets/mobs/equipment/{name}.json'] = to_json({'layers': {
                'humanoid': [{'texture': f'mobs:{name}'}], 'humanoid_leggings': [{'texture': f'mobs:{name}'}]}})
    return files


if __name__ == '__main__':
    arguments = sys.argv[1:]
    if '--scripts' in arguments:
        where = arguments.index('--scripts')
        if where + 1 == len(arguments):
            raise SystemExit('--scripts needs the folder of the NpcsMC project')
        try:
            compile_scripts(Path(arguments[where + 1]))
        except ValueError as exc:
            raise SystemExit(str(exc))
        del arguments[where:where + 2]
    raise SystemExit(run(__doc__, ADDON, datapack, arguments))

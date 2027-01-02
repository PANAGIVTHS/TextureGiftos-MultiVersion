"""Tests for the mobs. Run: python -m unittest discover -s tests"""
import gzip
import json
import re
import sys
import unittest
from pathlib import Path
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import mobs
import structures
from bbmodel import Blockbench
from build_pack import collect


class MobTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.files = mobs.datapack('26.4.1')
        cls.pack = collect('26.4.1')
        cls.source = '\n'.join(data.decode() for path, data in cls.files.items() if path.endswith('.mcfunction'))
        cls.models = {name: Blockbench(mobs.MODELS / f'{name}.bbmodel') for name in mobs.MODELLED}

    def test_committed_zips_are_up_to_date(self):
        for version in mobs.ADDON.versions:
            target = mobs.ADDON.zip_path(version)
            with ZipFile(target) as archive:
                self.assertTrue({n: archive.read(n) for n in archive.namelist()} == mobs.datapack(version),
                                f'{target.name} is out of date. Run: python tools/mobs.py')

    def test_every_function_exists(self):
        used = set(re.findall(r'function mobs:([\w/]+)(?![\w/$])', self.source))
        used = {name for name in used if not name.endswith('/')}  # the rest is filled in later
        self.assertIn('troll/smash_hit', used)  # only the timeline in the Blockbench file calls it
        for name in used:
            self.assertIn(f'data/mobs/function/{name}.mcfunction', self.files)

    def test_no_other_datapack_is_needed(self):
        for name in set(re.findall(r'function ((?:phantom|std):[\w/]+)(?![\w/$])', self.source)):
            namespace, path = name.split(':')
            if not path.endswith('/'):  # the rest is filled in later
                self.assertIn(f'data/{namespace}/function/{path}.mcfunction', self.files)
        known = set(re.findall(r'registry (?:actions|checks|places)\."([\w:/]+)" set', self.source))
        scripts = self.files['data/mobs/function/generated/register.mcfunction'].decode()
        used = set(re.findall(r'(?:do|check):"([\w:/]+)"', scripts))
        self.assertIn('std:wander', used)
        self.assertEqual(used - known, set())
        tags = json.loads(self.files['data/phantom/tags/function/register.json'])['values']
        self.assertEqual({tag if isinstance(tag, str) else tag['id'] for tag in tags},
                         {'phantom:internal/register', 'std:generated/register', 'mobs:generated/register'})

    def test_every_mob_can_be_woken_and_told_to_despawn(self):
        read = lambda path: self.files[f'data/mobs/function/{path}.mcfunction'].decode()
        for name in mobs.SETTINGS:
            self.assertIn(f'tag=mobs.{name}] run return run function phantom:api/assign {{task:"mobs:{name}"}}', read('wake'))
            self.assertIn(f'#{name} mobs.despawn matches 1', read('despawn/check'))
            self.assertIn(f'scoreboard players set #{name} mobs.despawn 0', read('despawn/defaults'))  # all stay
            self.assertIn(f'#{name} mobs.despawn', read(f'despawn/{name}'))

    def test_the_dusk_archers_string_and_arrow_burn(self):
        for part in ('dusk/string_t', 'dusk/string_b', 'dusk/arrow', 'dusk_arrow'):
            texture = json.loads(self.pack[f'assets/mobs/models/item/{part}.json'])['textures']['1']
            moving = json.loads(self.pack[f'assets/mobs/textures/{texture.removeprefix("mobs:")}.png.mcmeta'])
            self.assertEqual(moving['animation'], {'frametime': 1, 'width': 64, 'height': 96})
        self.assertNotIn('1', json.loads(self.pack['assets/mobs/models/item/dusk/bow.json'])['textures'])

    def test_every_look_is_in_the_pack(self):
        used = set(re.findall(r'"minecraft:item_model"(?::| set value )"mobs:([\w/]+)"', self.source))
        for mob, model in self.models.items():
            self.assertTrue({f'{mob}/{part}' for part in model.parts} <= used)
        for name in used:
            self.assertIn(f'assets/mobs/items/{name}.json', self.pack)
        for texture in re.findall(r'(?:texture|cape):"mobs:([\w/]+)"', self.source):
            self.assertIn(f'assets/mobs/textures/{texture}.png', self.pack)

    def test_json_files_can_be_read(self):
        for path, data in self.files.items():
            if path.endswith('.json'):
                json.loads(data)

    def test_loops_end_where_they_begin(self):
        for mob, model in self.models.items():
            for name in mobs.SETTINGS[mob].get('gaits', mobs.GAITS):
                for part in model.parts:
                    start, end = (model.pose(name, part, time, 3) for time in (0, model.ticks(name) / 20))
                    for a, b in zip((*start[0], *start[1]), (*end[0], *end[1])):
                        self.assertAlmostEqual(a, b, places=4, msg=f'{mob} {name}: {part}')

    def test_every_mob_is_complete(self):
        for mob in mobs.SETTINGS:
            for file in (f'function/{mob}/summon.mcfunction', f'function/{mob}/tick.mcfunction', f'loot_table/{mob}.json'):
                self.assertIn(f'data/mobs/{file}', self.files)
            self.assertIn(f'mobs:{mob}"', self.source)  # its task
        for model in self.models:
            self.assertIn(f'data/mobs/function/{model}/die.mcfunction', self.files)
        self.assertNotRegex(self.source, r'\$[A-Z]+_[A-Z]+')  # every setting was filled in

    def test_models_can_be_hit(self):
        """The body is thinner than its model, so a cube around it takes the hits"""
        for mob in self.models:
            setting = mobs.SETTINGS[mob]
            init = self.files[f'data/mobs/function/{mob}/init.mcfunction'].decode()
            self.assertEqual(init.count('function mobs:rig/box {'), 2 if 'legs' in setting else 1)
            # No gap between what can be hit, from the ground to the top of the chest
            top = 1.8 * setting['hitbox']
            for key in ('legs', 'box'):
                if key in setting:
                    width, bottom = setting[key]
                    self.assertLessEqual(bottom, top, mob)
                    top = max(top, bottom + width)
            self.assertGreaterEqual(setting['bar'], top, mob)

    def test_models_die_in_several_ways(self):
        for mob, model in self.models.items():
            self.assertGreaterEqual(sum(name.startswith('death') for name in model.animations), 2, mob)

    def test_nothing_of_the_countess_stays_when_she_becomes_bats(self):
        model = self.models['countess']
        for part in model.parts:
            self.assertLess(model.matrix('scatter', part, .6)[2], .05, part)

    def test_every_blow_ends(self):
        """A looping animation never lets go of the mob: it would strike forever"""
        for mob, model in self.models.items():
            for name, animation in model.animations.items():
                if animation.get('loop') == 'loop':
                    self.assertNotIn('_hit', json.dumps(animation), f'{mob} {name}')

    def test_a_parry_follows_the_glint(self):
        """The sword glints 10 ticks before it lands, and only a shield that goes up after that parries"""
        text = {name: self.files[f'data/mobs/function/{name}.mcfunction'].decode()
                for name in ('knight/wind_up', 'parry/try', 'king/thrust_hit', 'king/slash_hit', 'king/slam_hit', 'king/whirl_hit')}
        window = int(re.search(r'mobs\.raised\nexecute unless score #gap mobs\.x matches 0\.\.(\d+)', text['parry/try'])[1])
        self.assertLess(window, 10)
        self.assertIn('mobs.state 10', text['knight/wind_up'])
        events = {command: tick for tick, command in self.models['king'].events('thrust')}
        self.assertEqual(events['function mobs:king/thrust_hit'] - events['function mobs:king/glint'], 10)
        self.assertEqual([name for name in text if name.startswith('king/') and 'strike_parry' in text[name]], ['king/thrust_hit'])

    def test_goblins_dodge_but_not_all_the_time(self):
        text = self.files['data/mobs/function/goblin/dodge.mcfunction'].decode()
        self.assertIn('mobs.rest run random value 40..60', text)
        for move in ('roll', 'step_r', 'step_l'):
            self.assertIn(f'goblin/anim/{move}/play', text)
        self.assertIn('mobs.rest matches 1.. run return run', self.files['data/mobs/function/goblin/each_tick.mcfunction'].decode())

    def test_the_mimic_takes_clicks_from_all_sides(self):
        """What takes the clicks has to cover the invisible body and its cube, and a longer arm has to end again"""
        mimic = mobs.SETTINGS['mimic']
        size = re.search(r'width:([\d.]+)f,height:([\d.]+)f', self.files['data/mobs/function/mimic/born.mcfunction'].decode())
        self.assertGreater(float(size[1]), 0.6 * mimic['hitbox'])
        self.assertGreater(float(size[2]), 1.8 * mimic['hitbox'])
        self.assertIn('mimic/reach_end', self.files['data/mobs/function/tick.mcfunction'].decode())

    def test_bosses_change_at_half_of_their_health(self):
        for boss in (name for name, mob in mobs.SETTINGS.items() if mob.get('boss')):
            script = (mobs.SCRIPTS / f'{boss}.phantom').read_text(encoding='utf-8')
            self.assertIn(f"health below {mobs.SETTINGS[boss]['health'] // 2} and", script)

    def test_every_mob_can_appear_by_itself(self):
        """In a place that is really chosen, and no more often than the random number allows. Or in its arena or camp"""
        where = ''.join(self.files[f'data/mobs/function/spawn/{name}.mcfunction'].decode() for name in ('where', 'by_day'))
        places = {place for mob in mobs.SETTINGS.values() for place in mob.get('spawns', {})}
        for place in places:
            self.assertIn(f'mobs:spawn/in/{place}\n', where)
            text = self.files[f'data/mobs/function/spawn/in/{place}.mcfunction'].decode()
            last = int(re.findall(r'matches \d+\.\.(\d+) ', text)[-1])
            self.assertIn(f'random value 1..{last}\n', text)
        at_sites = {name for site in structures.SITES.values() for name in site['mobs']}
        stands = self.files['data/mobs/function/site/stand.mcfunction'].decode()
        for name, mob in mobs.SETTINGS.items():
            self.assertTrue('spawns' in mob or name in at_sites or name == 'hollow', name)
            self.assertIn(f'data/mobs/function/spawn/{name}.mcfunction', self.files)
            if mob.get('boss'):
                self.assertNotIn('spawns', mob)
            if name in at_sites:
                self.assertIn(f'tag=mobs.stand_{name}]', stands)

    def test_arenas_and_camps(self):
        for name, site in structures.SITES.items():
            build = structures.drawn(name)
            self.assertEqual({mob for *_, tags in build.stands for mob in site['mobs'] if f'mobs.stand_{mob}' in tags}, set(site['mobs']))
            for x, y, z, tags in build.stands:  # on something, and with room for it
                x, z = int(x), int(z)
                self.assertNotIn(build.get(x, y - 1, z), ('air',), (name, tags))
                for up in range(3):
                    self.assertTrue(build.get(x, y + up, z).endswith(('air', 'carpet')), (name, tags, x, y + up, z))
            structure = json.loads(self.files[f'data/mobs/worldgen/structure/{name}.json'])
            self.assertEqual(structure['start_pool'], f'mobs:{name}')
            data = gzip.decompress(self.files[f'data/mobs/structure/{name}.nbt'])
            self.assertIn(f'mobs.site_{name}'.encode(), data)
            self.assertIn(f'tag=mobs.site_{name}]', self.files['data/mobs/function/site/returns.mcfunction'].decode())
        sets = [json.loads(self.files[f'data/mobs/worldgen/structure_set/{kind}.json']) for kind in structures.SPREAD]
        self.assertEqual({entry['structure'] for entry in sets[0]['structures'] + sets[1]['structures']}, {f'mobs:{name}' for name in structures.SITES})

    def test_every_arena_and_camp_can_be_found(self):
        menu = self.files['data/mobs/function/locate.mcfunction'].decode()
        asked = self.files['data/mobs/function/locate/asked.mcfunction'].decode()
        for number, name in enumerate(structures.SITES, 1):
            short = name.split('_')[0]
            self.assertIn(f'/trigger mobs.find set {number}"', menu)
            self.assertIn(f'matches {number} run return run function mobs:locate/{short}\n', asked + '\n')
            self.assertIn(f'"mobs:{name}"', self.files[f'data/mobs/function/locate/{short}.mcfunction'].decode())
            self.assertIn(f'data/mobs/tags/worldgen/structure/{name}.json', self.files)

    def test_one_hollow_for_each_group(self):
        read = lambda path: self.files[f'data/mobs/function/{path}.mcfunction'].decode()
        self.assertIn('mobs:hollow/wild/try', read('spawn/second'))
        self.assertIn('mobs.mine_hp', read('hollow/wild/settle'))
        self.assertIn('hollow/wild/peace', read('hollow/died'))
        self.assertIn('raining:true', read('hollow/nest/second'))
        self.assertIn('mobs:hollow/head', read('hollow/each_tick'))

    def test_the_mimic_only_drops_gold(self):
        loot = self.files['data/mobs/loot_table/mimic.json'].decode()
        self.assertEqual(re.findall(r'"name": "([^"]+)"', loot), ['minecraft:gold_ingot'])

    def test_only_those_from_eggs_stay(self):
        self.assertIn('tag=mobs.natural] at @s run function mobs:spawn/gone',
                      self.files['data/mobs/function/stay/tick.mcfunction'].decode())

    def test_string_and_arrow_only_show_while_he_draws(self):
        model = self.models['dusk']
        for part in ('string_t', 'string_b', 'arrow'):
            self.assertLess(model.pose('idle', part, 1, 3)[2], 0.05)
            self.assertLess(model.pose('run', part, 0.3, 3)[2], 0.05)
            self.assertGreater(model.pose('shoot', part, 0.8, 3)[2], 0.9)

    def test_nothing_of_the_skinwalker_shows_in_a_skin(self):
        model = self.models['skinwalker']
        for part in model.parts:
            self.assertEqual(model.pose('worn', part, 0.5, 1.8)[2], 0, part)
            self.assertEqual(model.pose('fold', part, 3.4, 1.8)[2], 0, part)
            self.assertEqual(model.pose('unfold', part, 0.5, 1.8)[2], 0, part)
        events = {command.split('/')[-1]: tick for tick, command in model.events('fold')}
        self.assertLess(events['take_face'], events['skin_on'])
        # While it changes, only the arms stick out of the player
        for part in model.parts:
            scale = model.pose('fold', part, events['skin_on'] / 20 + 0.1, 1.8)[2]
            self.assertLess(scale, 0.45 if not part.startswith(('arm', 'fore', 'hand')) else 1.1, part)

    def test_the_skinwalker_is_only_a_stranger_if_there_is_nobody_else(self):
        text = self.files['data/mobs/function/skinwalker/choose_face.mcfunction'].decode()
        last_look = text.rindex('run function mobs:skinwalker/choose_real')
        self.assertLess(text.index('#old mobs.as -1'), last_look)
        found = text.index('execute if score #found mobs.x matches 1 run return')
        self.assertTrue(last_look < found < text.index('people/stranger'))

    def test_the_skinwalker_has_its_own_head_without_a_skin(self):
        events = {command.split('/')[-1]: tick for tick, command in self.models['skinwalker'].events('unfold')}
        self.assertLess(events['skin_off'], events['lose_face'])
        own = self.files['data/mobs/function/skinwalker/own_face.mcfunction'].decode()
        self.assertIn('mobs:skinwalker/face', own)
        # Also when something interrupted the animation
        self.assertIn('skinwalker/own_face', self.files['data/mobs/function/skinwalker/hunt.mcfunction'].decode())

    def test_the_skinwalker_can_be_hit_after_it_changed_back(self):
        setting = mobs.SETTINGS['skinwalker']
        text = self.files['data/mobs/function/skinwalker/skin_off.mcfunction'].decode()
        chest, legs = re.search(r'boxes {chest:([\d.]+),legs:([\d.]+)}', text).groups()
        self.assertAlmostEqual(float(chest) * 0.52, setting['box'][0], places=3)
        self.assertAlmostEqual(float(legs) * 0.52, setting['legs'][0], places=3)

    def test_the_hollow_finds_windows_and_leaves_things_alone(self):
        read = lambda path: self.files[f'data/mobs/function/hollow/{path}.mcfunction'].decode()
        self.assertEqual(read('window/row').count('#mobs:window positioned'), 19)
        self.assertEqual(read('window/layer').count('window/row'), 19)
        for path in ('snuff', 'door', 'climb/window', 'tear/again'):  # nothing in the world changes without mob_griefing
            self.assertIn('gamerule mob_griefing', read(path))
        for name in ('lean2', 'sneak', 'climb_in', 'drop_in', 'squeeze_door', 'squeeze_gap', 'tear_open', 'stride', 'corner_out_l', 'corner_out_r', 'corner_back_l', 'duck', 'cling', 'hang', 'bedside', 'feed', 'bury', 'drag', 'slam', 'reach_up'):
            self.assertIn(f'data/mobs/function/hollow/anim/{name}/play.mcfunction' if name != 'drag' else
                          'data/mobs/function/hollow/kill/pull.mcfunction', self.files)
        script = (mobs.MODELS.parent / 'scripts/hollow.phantom').read_text()
        for memory in ('windows', 'victims', 'corners'):
            self.assertIn(f'memory {memory} holds', script)

    def test_the_hollow_has_a_home(self):
        read = lambda path: self.files[f'data/mobs/function/{path}.mcfunction'].decode()
        self.assertNotIn('mobs.natural', read('hollow/wild/come'))  # it does not despawn
        self.assertIn('unless entity @s[tag=mobs.by_day]', read('hollow/each_second'))
        script = (mobs.MODELS.parent / 'scripts/skinwalker.phantom').read_text()
        self.assertIn('remember bring_to_me in skills', script)

    def test_the_fake_hollows_are_harmless(self):
        read = lambda name: self.files[f'data/mobs/function/hollow/fakes/{name}.mcfunction'].decode()
        self.assertIn('tag @s remove mobs.lead', read('part'))  # else they count as one that died
        self.assertIn('scoreboard players set @s mobs.id 0', read('part'))
        for name in ('poses', 'right_there'):
            self.assertRegex(read(name), r'scoreboard players set @s mobs.wait \d+')  # they go away by themselves
            self.assertNotRegex(read(name), r'anim/(claw|grab|lunge)/')
        self.assertIn('hollow/fakes/begin', self.files['data/mobs/function/hollow/scream.mcfunction'].decode())

    def test_the_hollow_climbs_and_digs(self):
        read = lambda name: self.files[f'data/mobs/function/hollow/{name}.mcfunction'].decode()
        for name in ('haul/dig_out', 'haul/layer'):
            self.assertIn('#mobs:holds', read(name))  # chests and obsidian stay
        self.assertIn('gamerule mob_griefing', read('hide/second'))
        self.assertIn('if entity @s[tag=mobs.angry] run return run function mobs:hollow/haul/chase', read('haul/second'))
        self.assertIn('hollow/haul/out', read('haul/chase'))  # out of a pit, also while it hunts
        # However it ends, it can walk again
        for name in ('haul/let_go', 'haul/falls_in', 'haul/up_there'):
            self.assertIn('hollow/haul/over', read(name))
        for tag in ('hauls', 'locked', 'to_top'):
            self.assertIn(f'tag @s remove mobs.{tag}', read('haul/over'))
        self.assertIn('hollow/climb/done', read('haul/over'))

    def test_the_hollow_never_heals_and_fears_no_fall(self):
        files = {path: data.decode() for path, data in self.files.items() if '/function/hollow/' in path and path.endswith('.mcfunction')}
        self.assertFalse([path for path, text in files.items() if 'regeneration' in text or 'instant_health' in text])
        self.assertFalse([path for path, text in files.items() if 'bossbar' in text])
        self.assertIn('phantom.fall 0', files['data/mobs/function/hollow/each_tick.mcfunction'])
        self.assertEqual(mobs.SETTINGS['hollow']['health'], mobs.SETTINGS['king']['health'])

    def test_rare_drops_stay_rare_in_every_version(self):
        for version, old in (('26.1', True), ('26.4.1', False)):
            files = mobs.datapack(version)
            tables = [data.decode() for path, data in files.items() if '/mobs/loot_table/' in path]
            self.assertTrue(any('random_chance' in table for table in tables))
            for table in tables:
                self.assertEqual('"conditions"' in table, old and 'random_chance' in table)

    def test_a_grave_has_runes_but_works_without_that_addon(self):
        self.assertNotIn('runes:', self.files['data/mobs/loot_table/grave.json'].decode())  # the world would not load
        self.assertIn('{loot:"runes:any"}', self.files['data/mobs/function/digger/runes.mcfunction'].decode())
        self.assertFalse([path for path, data in self.files.items() if '/function/digger/' in path and b'more/raise' in data])

    def test_hands_from_the_ground_leave_no_bones(self):
        function = lambda name: self.files[f'data/mobs/function/{name}.mcfunction'].decode()
        reach = float(re.search(r'tag=mobs.new_hand,distance=\.\.([\d.]+)\]', function('zones/end')).group(1))
        for bone in re.findall(r'summon item_display ~(\S+) ~(\S+) ~(\S+) ', function('zones/grab')):
            self.assertLess(sum(float(part) ** 2 for part in bone) ** 0.5, reach)
        self.assertIn('tag=mobs.zone_part', function('more/second'))  # removes those left by older versions

    def test_who_is_hidden_does_not_stand_up_again(self):
        function = lambda name: self.files[f'data/mobs/function/{name}.mcfunction'].decode()
        for gone, back in (('antlered/sink', 'antlered/come_out'), ('countess/bats', 'countess/reform')):
            self.assertIn('tag @s add mobs.still', function(gone))  # without it the idle pose starts again
            self.assertIn('tag @s remove mobs.still', function(back))

    def test_nothing_dies_but_the_mob(self):
        # A sword of a player in Creative also hits what walks inside the body
        self.assertIn('resistance infinite 4', self.files['data/mobs/function/rig/tough.mcfunction'].decode())
        for name in mobs.SETTINGS:
            self.assertIn('function mobs:rig/tough', self.files[f'data/mobs/function/{name}/driver.mcfunction'].decode())

    def test_death_animations_do_not_kill_the_model(self):
        # Their events run as the first part of the model. Without it, all the others stay there forever
        def kills(name, seen):
            if name in seen or f'data/mobs/function/{name}.mcfunction' not in self.files or name == 'rig/vanish':
                return
            seen.add(name)
            for line in self.files[f'data/mobs/function/{name}.mcfunction'].decode().splitlines():
                self.assertNotRegex(line, r'^(execute as @s\S* run )?kill @s', name)
                for other in re.findall(r'^(?:execute (?:(?! as ).)* run )?function mobs:([\w/]+)', line):
                    kills(other, seen)
        for path in self.files:
            if re.fullmatch(r'data/mobs/function/\w+/anim/death\w*/tick\.mcfunction', path):
                kills(path[len('data/mobs/function/'):-len('.mcfunction')], set())

    def test_who_is_under_the_ground_cannot_be_hit(self):
        function = lambda name: self.files[f'data/mobs/function/{name}.mcfunction'].decode()
        for gone, back in (('antlered/sink', 'antlered/come_out'), ('countess/bats', 'countess/reform'),
                           ('mandrake/plant', 'mandrake/pull_out'), ('scorpion/lurk', 'scorpion/strike_out')):
            self.assertIn('function mobs:more/no_body', function(gone))
            mob, size = gone.split('/')[0], re.search(r'body_back \{body:([\d.]+),', function(back)).group(1)
            self.assertIn(f'attribute @s scale base set {size}\n', function(f'{mob}/init'))

    def test_memories_that_should_fade_do(self):
        script = (mobs.MODELS.parent / 'scripts/countess.phantom').read_text()
        self.assertIn('memory drunk_up for', script)  # `remember x 1 for 8s` never forgets
        self.assertIn('remember 1 in drunk_up', script)

    def test_no_endless_gifts(self):
        # What someone gives for a thing must not be a thing that gets you another gift, not from others either
        takes = {'digger_find': ('bones', 'carrion'), 'pilgrim_gift': ('alms',), 'kobold_trade': ('ores',), 'piper_gift': ('bribes',)}
        wants = {gift: {item for tag in tags for item in json.loads(self.files[f'data/mobs/tags/item/{tag}.json'])['values']}
                 for gift, tags in takes.items()}
        wants['mandrake_gift'] = {'minecraft:bone_meal'}
        gives = {gift: set(re.findall(r'"name": ?"([^"]+)"', self.files[f'data/mobs/loot_table/{gift}.json'].decode())) for gift in wants}
        def reached(gift, seen=()):
            self.assertNotIn(gift, seen, 'goes in circles')
            for other in wants:
                if gives[gift] & wants[other]:
                    reached(other, (*seen, gift))
        for gift in wants:
            reached(gift)
        # And no gift when there was nothing to take
        for name in ('digger/find', 'pilgrim/bless', 'kobold/trade', 'piper/paid', 'mandrake/fed'):
            function = self.files[f'data/mobs/function/{name}.mcfunction'].decode()
            self.assertLess(function.index('unless entity @s[tag=mobs.got_it] run return 0'), function.index('loot spawn'))

    def test_cooldowns_run_out(self):
        # `remember x 1 for 9s` never runs out. What does: `memory x for 9s` and `remember 1 in x`
        for script in (mobs.MODELS.parent / 'scripts').glob('*.phantom'):
            self.assertEqual(re.findall(r'remember \w+ \S+ for \d+s', script.read_text()), [], script.name)

    def test_nothing_under_the_ground_can_be_hit(self):
        function = lambda name: self.files[f'data/mobs/function/{name}.mcfunction'].decode()
        for down, up in (('ghoul/lie', 'ghoul/get_up'), ('warden/sunk', 'warden/come_up'), ('wyrm/under', 'wyrm/solid')):
            self.assertIn('function mobs:more/no_body', function(down))
            self.assertIn('function mobs:more/body_back', function(up))
        self.assertLess(function('rig/box_tick').index('#gone'), function('rig/box_tick').index('~$(y)') if '~$(y)' in function('rig/box_tick') else 10 ** 6)
        for name in mobs.MODELLED:
            tick = function(f'{name}/tick')
            if 'box_tick' in tick:
                self.assertLess(tick.index('tag=mobs.gone'), tick.index('box_tick'))

    def test_no_names_over_their_heads(self):
        self.assertIn('team modify mobs.nameless nametagVisibility never', self.source)
        # Only the skinwalker shows one, while it looks like a player
        shown = [path for path, data in self.files.items() if '/data/mobs/' in '/' + path and b'phantom_bodies' in data and path.endswith('.mcfunction')]
        self.assertEqual(shown, ['data/mobs/function/skinwalker/skin_on.mcfunction'])

    def test_thrown_axes_turn(self):
        for name in ('chief', 'headsman'):
            self.assertIn('mobs:shots/spin', self.files[f'data/mobs/function/{name}/hurl.mcfunction'].decode())

    def test_mobs_heal_by_a_part_of_their_health(self):
        function = lambda name: self.files[f'data/mobs/function/{name}.mcfunction'].decode()
        self.assertIn('mobs:more/heal {by:75,to:75}', function('cyclops/burp'))
        # The Hollow never heals, whoever does it
        self.assertLess(function('more/heal').index('tag=mobs.hollow] run return 0'), function('more/heal').index('entity @s Health float'))

    def test_older_versions_do_not_have_them(self):
        self.assertFalse(any('assets/mobs/' in path for path in collect('1.21.11')))


if __name__ == '__main__':
    unittest.main()

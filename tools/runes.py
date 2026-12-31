#!/usr/bin/env python3
"""Build the runes datapack: stats for weapons, and runes that go into them at a rune table.

  python tools/runes.py                     build every version
  python tools/runes.py --version 1.21.11   build one version (repeatable)
  python tools/runes.py --check             check everything, write nothing

Base stats, runes, drop chances and wild runes are in addons/runes/settings.json. The ZIPs go to
addons/runes/versions/. build_pack.py adds the looks to the resource pack.
"""
from __future__ import annotations

import json

import tenryu
from addon import NEW_LOOT_KEYS, Addon, rename_loot_keys, run
from config import ROOT, at_least
from pack_files import to_json

ADDON = Addon(ROOT / 'addons/runes', 'Runes_Datapack', 'Runes')
SETTINGS = json.loads((ADDON.folder / 'settings.json').read_text(encoding='utf-8'))
AWAY_ENDS = [half / 2 for half in range(4, 24)]  # blocks: 2, 2.5 ... 11.5
DEALT_ENDS = [half / 2 + 0.25 for half in range(1, 200)]  # damage: 0.75, 1.25 ... 99.75
ENTITY_TYPE = '26.2'  # entity predicates call it "minecraft:entity_type" instead of "type"

STATS = {'damage': 'Damage', 'crit_chance': 'Crit Chance', 'crit_damage': 'Crit Damage',
         'attack_speed': 'Attack Speed', 'status_chance': 'Status Chance', 'status_damage': 'Status Damage'}
EFFECTS = {'flame': 'Hits can burn', 'poison': 'Hits can poison', 'wither': 'Hits can wither'}
# Stored as whole numbers: setting -> (name in the datapack, factor)
BASE = {'damage': ('damage', 100), 'crit_chance': ('crit_chance', 10), 'crit_damage': ('crit_damage', 100),
        'status_chance': ('status_chance', 10), 'attacks_per_second': ('attacks_per_second', 100)}
# Crit levels, with the colors of the damage numbers
TIERS = [('Normal', '#FFFFFF'), ('Gold', '#FFD84A'), ('Orange', '#FF9A3D'), ('Red', '#FF5A4A'),
         ('Red !', '#FF5A4A'), ('Red !!', '#FF5A4A'), ('Red !!!', '#FF5A4A')]
# These can be left out: the crit chance for all weapons counts then, and the normal reach
OPTIONAL = {'jump_crit_chance': ('jump_crit_chance', 10), 'reach': ('reach', 100)}
COLORS = {'common': '#F0C9A0', 'uncommon': '#E8F1F7', 'rare': '#FFE28A', 'wild': '#E6CCFF'}
GOOD, BAD = '#D8E2E8', '#FF8A8A'

# Slots of the table, a barrel with 3 rows. The screen art shows the same places.
SWORD, INFO, SOCKETS, NEW, BUTTON, OLD = 10, 19, (3, 4, 5, 6, 21, 22, 23, 24), 8, 17, 26


def text(content, color):
    return {'text': content, 'color': color, 'italic': False}


# Recipes only look at the kind of item, so every rune needs its own. Spawn eggs cannot be found in
# survival, and without entity data they do nothing.
WILD_ITEM, DUST_ITEM = 'minecraft:allay_spawn_egg', 'minecraft:bat_spawn_egg'
NO_EGG = {'!minecraft:entity_data': {}}
# The same on every rune, or two of a kind would not stack
FREE_RUNE = {'socketed': False, 'wild_slot': False, 'fresh': False}
STACK = 16


def rune_components(key):
    rune = SETTINGS['runes'][key]
    unknown = set(rune) - {'name', 'rarity', 'effect', 'fits', 'base_item', *STATS}
    if unknown or rune['rarity'] not in SETTINGS['drop_weights'] or rune.get('effect', 'flame') not in EFFECTS:
        raise ValueError(f'settings.json: rune {key!r} has an unknown stat, rarity or effect')
    if 'fits' not in rune or not rune.get('base_item', '').endswith('_spawn_egg'):
        raise ValueError(f'settings.json: rune {key!r} needs "fits" (an item for its recipe) and "base_item" (a spawn egg)')
    if [WILD_ITEM, DUST_ITEM, *(other['base_item'] for other in SETTINGS['runes'].values() if 'base_item' in other)].count(rune['base_item']) > 1:
        raise ValueError(f'settings.json: rune {key!r} needs a base_item that nothing else uses')
    lore = [text(EFFECTS[rune['effect']], GOOD)] if 'effect' in rune else []
    lore += [text(f'{rune[stat]:+}% {label}', GOOD if rune[stat] > 0 else BAD)
             for stat, label in STATS.items() if stat in rune]
    data = {'id': key, **{k: v for k, v in rune.items() if k in STATS or k == 'effect'}}
    return {**NO_EGG, 'minecraft:custom_data': {'rune': data, **FREE_RUNE}, 'minecraft:item_model': f'runes:{key}',
            'minecraft:tooltip_style': f'runes:{rune["rarity"]}', 'minecraft:max_stack_size': STACK,
            'minecraft:custom_name': text(f'{rune["name"]} Rune', COLORS[rune['rarity']]),
            'minecraft:lore': ['', *lore]}


DUST = {**NO_EGG, 'minecraft:custom_data': {'rune_dust': True}, 'minecraft:item_model': 'runes:dust',
        'minecraft:custom_name': text('Rune Dust', '#F2DFB0'), 'minecraft:lore': [text('For crafting runes', '#8FA6AD')]}
BLANK_WILD = {**NO_EGG, 'minecraft:max_stack_size': 1, 'minecraft:custom_data': {'wild_rune': 'new'}, 'minecraft:item_model': 'runes:wild',
              'minecraft:tooltip_style': 'runes:wild', 'minecraft:custom_name': text('Wild Rune', COLORS['wild']),
              'minecraft:lore': ['', text('Random stats', GOOD)]}
TABLE = {'minecraft:custom_data': {'rune_table': True}, 'minecraft:item_name': {'text': 'Rune Table'},
         'minecraft:lore': [text('Put runes into your weapon', '#8FA6AD')]}


def base_stats(where, stats):
    if set(stats) - set(OPTIONAL) != set(BASE):
        raise ValueError(f'settings.json: {where} needs exactly these stats: {", ".join(BASE)}')
    return {name: round(stats[key] * factor) for key, (name, factor) in {**BASE, **OPTIONAL}.items() if key in stats}


def weapons():
    """Base stats of every weapon, and of Tenryū at each level."""
    levels = [{state: base_stats(f'tenryu level {number}', stats) for state, stats in level.items()}
              for number, level in enumerate(SETTINGS['tenryu_levels'], 1)]
    if not 1 <= SETTINGS['tenryu_level'] <= len(levels):
        raise ValueError(f'settings.json: tenryu_level must be from 1 to {len(levels)}')
    normal = {name: base_stats(name, stats) for name, stats in SETTINGS['weapons'].items()}
    normal.update({f'tenryu_{state}': stats for state, stats in levels[SETTINGS['tenryu_level'] - 1].items()})
    return normal, levels


def loot_table(item, components):
    return {'type': 'minecraft:command', 'pools': [{'rolls': 1, 'entries': [{
        'type': 'minecraft:item', 'name': item,
        'functions': [{'function': 'minecraft:set_components', 'components': components}]}]}]}


def drops(rarities):
    """A random rune; settings.json says how often each rarity comes."""
    by_rarity = {}
    for key, rune in SETTINGS['runes'].items():
        if rune['rarity'] in rarities:
            by_rarity.setdefault(rune['rarity'], []).append(key)
    return {'type': 'minecraft:command', 'pools': [{'rolls': 1, 'entries': [
        {'type': 'minecraft:loot_table', 'value': f'runes:{key}',
         'weight': max(1, round(SETTINGS['drop_weights'][rarity] * 100 / len(keys)))}
        for rarity, keys in by_rarity.items() for key in keys]}]}


def recipes():
    """All crafting recipes as {name: recipe}."""
    def shaped(pattern, key, item, components, count=1):
        return {'type': 'minecraft:crafting_shaped', 'category': 'misc', 'pattern': pattern, 'key': key,
                'result': {'id': item, 'components': components, 'count': count}}

    def shapeless(ingredients, item, components, count=1, group=None):
        return {'type': 'minecraft:crafting_shapeless', 'category': 'misc', **({'group': group} if group else {}),
                'ingredients': ingredients, 'result': {'id': item, 'components': components, 'count': count}}

    dust = SETTINGS['dust']
    result = {
        'table': shaped(['ALA', 'LBL', 'ALA'],
                        {'A': 'minecraft:amethyst_shard', 'L': 'minecraft:lapis_lazuli', 'B': 'minecraft:barrel'},
                        'minecraft:barrel', TABLE),
        'wild': shaped(['AAA', 'AEA', 'AAA'], {'A': 'minecraft:amethyst_block', 'E': 'minecraft:echo_shard'},
                       WILD_ITEM, BLANK_WILD),
        'break_wild': shapeless([WILD_ITEM], DUST_ITEM, DUST, dust['from_breaking']['wild'], 'rune_dust')}
    for key, rune in SETTINGS['runes'].items():
        components, item, cost = rune_components(key), rune['base_item'], dust['for_crafting'][rune['rarity']]
        if not 1 <= cost <= 8:
            raise ValueError('settings.json: dust for_crafting must be from 1 to 8, to fit into the crafting table')
        result[f'break_{key}'] = shapeless([item], DUST_ITEM, DUST, dust['from_breaking'][rune['rarity']], 'rune_dust')
        result[f'make_{key}'] = shapeless([DUST_ITEM] * cost + [rune['fits']], item, components)
        # Like smithing templates
        key_items = {'D': 'minecraft:diamond', 'R': item, 'F': rune['fits']}
        result[f'copy_{key}'] = shaped(['DRD', 'DFD', 'DDD'], key_items, item, components, 2)
    return result


def unlock(item, names):
    """Show recipes in the recipe book once a player has the item."""
    return {'criteria': {'has_it': {'trigger': 'minecraft:inventory_changed', 'conditions': {'items': [{'items': item}]}}},
            'rewards': {'recipes': [f'runes:{name}' for name in names]}}


def snbt(value):
    """JSON the way commands write it: true becomes 1b."""
    return json.dumps(value, ensure_ascii=False).replace(': true', ': 1b')


def killed(version, monsters):
    """The condition of an advancement for killing one of these monsters."""
    entity = 'minecraft:entity_type' if at_least(version, ENTITY_TYPE) else 'type'
    condition = {'condition': 'minecraft:entity_properties', 'entity': 'this', 'predicate': {entity: monsters}}
    return rename_loot_keys(condition) if at_least(version, NEW_LOOT_KEYS) else [condition]


def player_attack(version, **conditions):
    tag = ('#' if at_least(version, NEW_LOOT_KEYS) else '') + 'minecraft:is_player_attack'
    damage = {'type': {'tags': [{'id': tag, 'expected': True}]}, **conditions.pop('damage', {})}
    return {'trigger': 'minecraft:player_hurt_entity', 'conditions': {**conditions, 'damage': damage}}


def ranges(ends):
    """Ranges that leave no gap: up to the first end, between two ends, and from the last one on."""
    return [{**({'min': low} if low else {}), **({'max': high} if high else {})}
            for low, high in zip([None, *ends], [*ends, None])]


def away_criteria(version):
    """One for each half block between the player and the mob. A hit always fits one of them."""
    distance = 'minecraft:distance' if at_least(version, ENTITY_TYPE) else 'distance'
    criteria = {}
    for end, absolute in zip([*AWAY_ENDS, AWAY_ENDS[-1] + 0.5], ranges(AWAY_ENDS)):
        entity = {'condition': 'minecraft:entity_properties', 'entity': 'this', 'predicate': {distance: {'absolute': absolute}}}
        entity = rename_loot_keys(entity) if at_least(version, NEW_LOOT_KEYS) else [entity]
        criteria[f'away_{round(end * 100)}'] = player_attack(version, entity=entity)
    return criteria


def dealt_criteria(version):
    """One for each half point of damage. A hit always fits one of them."""
    return {f'dealt_{round(end * 100)}': player_attack(version, damage={'dealt': dealt})
            for end, dealt in zip([*DEALT_ENDS, 10000], ranges(DEALT_ENDS))}


def read_criteria(advancement, score, names):
    return '\n'.join(f'execute if entity @s[advancements={{runes:{advancement}={{{name}=true}}}}] run '
                     f'scoreboard players set #{score} runes {name.split("_")[1]}' for name in names)


def words(version):
    """What the $WORDS in the datapack stand for."""
    kind = 'type' if at_least(version, NEW_LOOT_KEYS) else 'function'
    away, dealt = away_criteria(version), dealt_criteria(version)

    def data(tag):
        return snbt({kind: 'minecraft:set_custom_data', 'tag': tag})

    def part(model, *extra):
        return (f'minecraft:paper[custom_data={{table_part:1b}},item_model="runes:{model}",max_stack_size=1,'
                + ','.join(extra) + ']')

    def score(name, value):
        return f'scoreboard players set #{name} runes {value}'

    base = [f'execute store result score #{name} runes run data get storage runes: base.{field}'
            for name, field in (('damage', 'damage'), ('crit_chance', 'crit_chance'), ('crit_damage', 'crit_damage'),
                                ('status_chance', 'status_chance'), ('rate_base', 'attacks_per_second'))]
    base += [score('speed', 100), score('status_damage', 100)]

    everything = [*STATS, *EFFECTS]
    sums = [f'execute store result score #sum_{name} runes run data get storage runes: sword.runes.sum.{name}'
            for name in everything]
    apply = []
    for stat in STATS:
        score_name = {'attack_speed': 'speed'}.get(stat, stat)
        apply += [f'scoreboard players add #sum_{stat} runes 100',
                  f'execute if score #sum_{stat} runes matches ..9 run {score(f"sum_{stat}", 10)}',
                  f'scoreboard players operation #{score_name} runes *= #sum_{stat} runes',
                  f'scoreboard players operation #{score_name} runes /= #100 runes']
    apply += [score('effects', 0), *(f'scoreboard players operation #effects runes += #sum_{e} runes' for e in EFFECTS)]

    pick = []
    for effect in EFFECTS:
        pick += [f'execute if score #sum_{effect} runes matches 1 if score #pick runes matches 0 '
                 f'run return run function runes:effect/start {{name:"{effect}"}}',
                 f'execute if score #sum_{effect} runes matches 1 run scoreboard players remove #pick runes 1']

    particle = {'flame': 'flame ~ ~1 ~ 0.3 0.5 0.3 0.01 1', 'wither': 'smoke ~ ~1 ~ 0.3 0.5 0.3 0.01 2',
                'poison': 'entity_effect{color:[0.4,0.8,0.2,1.0]} ~ ~1 ~ 0.3 0.5 0.3 0 1'}
    ticks = []
    for effect in EFFECTS:
        ticks += [f'execute at @e[scores={{runes.{effect}=1..}}] run particle minecraft:{particle[effect]}',
                  f'execute as @e[scores={{runes.{effect}=1..}}] run function runes:effect/tick {{name:"{effect}"}}']

    normal, levels = weapons()
    constants = [score('with_bad', 100 + SETTINGS['wild_rune']['bonus_with_bad_stat_percent'])]
    for effect, spec in SETTINGS['effects'].items():
        constants += [score(f'{effect}_share', spec['percent_of_hit']), score(f'{effect}_seconds', spec['seconds']),
                      score(f'{effect}_ticks', spec['seconds'] * 20)]
    names = SETTINGS['wild_rune']['names']
    pool = [{'stat': stat, 'label': STATS[stat], 'low': low, 'high': high}
            for stat, (low, high) in SETTINGS['wild_rune']['ranges'].items()]
    constants += [f'data modify storage runes: tiers set value '
                  f'{snbt([{"name": name, "color": color} for name, color in TIERS])}',
                  f'data modify storage runes: normal set value {snbt(normal)}',
                  f'data modify storage runes: levels set value {snbt([{}, *levels])}',
                  f'data modify storage runes: any_other_item set value {snbt(base_stats("any_other_item", SETTINGS["any_other_item"]))}',
                  # Admin commands: factor of each stat, times 10 to round
                  f'data modify storage runes: units set value {snbt({key: factor * 10 for key, (_, factor) in {**BASE, **OPTIONAL}.items()})}',
                  f'data modify storage runes: stats set value {snbt(pool)}',
                  f'data modify storage runes: names set value {snbt({"a": names[0], "b": names[1]})}']

    # The line with damage and speed in Tenryū's tooltip. Its font makes spaces of an exact width.
    def space(digits):
        shown = '8' * digits + '.8 Damage   8.88 Speed'
        return tenryu.space((tenryu.TOOLTIP_WIDTH - tenryu.text_width(shown)) // 2)['text']
    line = ['', {**tenryu.art('$(space)')}, tenryu.text('$(whole).$(tenth)'), tenryu.text(' Damage   ', '#8FA6AD'),
            tenryu.text('$(speed)'), tenryu.text(' Speed', '#8FA6AD')]

    def attribute(name, amount):
        return (f'{{type:"minecraft:{name}",id:"minecraft:base_{name}",amount:{amount}d,'
                'operation:"add_value",slot:"mainhand"}')
    modifiers = ','.join([attribute('attack_damage', '$(damage_bonus)'), attribute('attack_speed', '$(speed_bonus)'),
                          attribute('entity_interaction_range', '$(reach)')])
    def function(name, rest):
        return f'{{{kind}:"minecraft:{name}",{rest}}}'
    numbers = (function('set_components', f'components:{{"minecraft:attribute_modifiers":[{modifiers}]}}') + ','
               + function('set_custom_data', 'tag:{runes_for:"$(state)",runes_rev:$(rev)}'))
    tenryu_modifier = '[' + numbers + ',' + function(
        'set_lore', f'mode:"replace_section",offset:{tenryu.STATS_LINE},size:1,lore:[{snbt(line)}]') + ']'

    # Commands cannot round, so each number is written as a whole part and one decimal
    shown = (('damage', 'Damage', 10, ''), ('crit_chance', 'Crit chance', 1, '%'), ('crit_damage', 'Crit damage', 10, 'x'),
             ('status_chance', 'Status chance', 1, '%'), ('status_damage', 'Status damage', None, '%'),
             ('rate_shown', 'Hits per second', 10, ''), ('low', None, 10, ''), ('low_chance', None, None, ''),
             ('high', None, 10, ''), ('high_chance', None, None, ''))
    info = ['scoreboard players operation #rate_shown runes = #speed runes',
            'scoreboard players operation #rate_shown runes *= #rate_base runes',
            'scoreboard players operation #rate_shown runes /= #100 runes',
            '# The two crit levels that can happen, their damage and how often they come',
            'scoreboard players operation #level runes = #crit_chance runes',
            'scoreboard players operation #level runes /= #1000 runes',
            'function runes:hit/strength', 'scoreboard players operation #low runes = #hit runes',
            'scoreboard players operation #high_chance runes = #crit_chance runes',
            'scoreboard players operation #high_chance runes %= #1000 runes',
            'scoreboard players add #high_chance runes 5',
            'scoreboard players operation #high_chance runes /= #10 runes',
            'scoreboard players operation #low_chance runes = #100 runes',
            'scoreboard players operation #low_chance runes -= #high_chance runes',
            'scoreboard players operation #part runes = #level runes',
            f'execute if score #part runes matches {len(TIERS)}.. run scoreboard players set #part runes {len(TIERS) - 1}',
            'execute store result storage runes: pick.low int 1 run scoreboard players get #part runes',
            'scoreboard players add #level runes 1',
            'scoreboard players operation #part runes = #level runes',
            f'execute if score #part runes matches {len(TIERS)}.. run scoreboard players set #part runes {len(TIERS) - 1}',
            'execute store result storage runes: pick.high int 1 run scoreboard players get #part runes',
            'function runes:hit/strength', 'scoreboard players operation #high runes = #hit runes',
            'function runes:tiers with storage runes: pick']
    sheet = []
    for name, label, divide, unit in shown:
        info.append(f'scoreboard players operation #part runes = #{name} runes')
        if divide == 10:
            info.append('scoreboard players operation #part runes /= #10 runes')
        value = f'$({name}_shown)'
        if divide:
            info += ['scoreboard players operation #tenth runes = #part runes',
                     'scoreboard players operation #tenth runes %= #10 runes',
                     f'execute store result storage runes: show.{name}_shown_tenth int 1 run scoreboard players get #tenth runes',
                     'scoreboard players operation #part runes /= #10 runes']
            value += f'.$({name}_shown_tenth)'
        info.append(f'execute store result storage runes: show.{name}_shown int 1 run scoreboard players get #part runes')
        if label:
            sheet.append(['', text(f'{label}: ', '#8FA6AD'), text(value + unit, 'white')])
    for tier in ('low', 'high'):
        sheet.append(['', text(f'$({tier}_name): ', f'$({tier}_color)'),
                      text(f'$({tier}_shown).$({tier}_shown_tenth)', 'white'),
                      text(f' in $({tier}_chance_shown)% of hits', '#8FA6AD')])
    sheet.append(text('Falling: +$(jump)% crit chance', '#8FA6AD'))
    info += ['scoreboard players operation #part runes = #jump_chance runes',
             'scoreboard players operation #part runes /= #10 runes',
             'execute store result storage runes: show.jump int 1 run scoreboard players get #part runes']
    lore = snbt([entry for entry, (name, *_) in zip(sheet, shown) if name in ('crit_chance', 'crit_damage', 'status_chance')])
    tell = snbt([part for entry in sheet for part in (*(entry[1:] if isinstance(entry, list) else [entry]), '\n')][:-1])

    def in_inventory(match, modifier):
        return '\n'.join(f'execute if items entity @s container.{slot} *[custom_data~{match}] '
                         f'run item modify entity @s container.{slot} {modifier}' for slot in range(36))
    free = data(FREE_RUNE).replace(': false', ': 0b')
    unused = [slot for slot in range(27) if slot not in (SWORD, INFO, OLD, BUTTON, NEW, *SOCKETS)]

    def fill(slot, condition=''):
        return (f'execute {condition}unless items block ~ ~ ~ container.{slot} *[custom_data~{{table_part:1b}}] '
                f'run function runes:table/fill {{slot:{slot}}}')
    wild = (WILD_ITEM + '[!entity_data,custom_data={rune:$(rune),socketed:0b,wild_slot:0b,fresh:0b},item_model="runes:wild",tooltip_style="runes:wild",'
            f'max_stack_size=1,custom_name={snbt(text("$(a)$(b) Rune", COLORS["wild"]))},lore=$(lore)]')
    cost = SETTINGS['reroll_cost']

    def old(where):
        return f'execute if items {where} minecraft:paper[custom_data~{{rune:{{}}}}] run function runes:old/convert {{where:"{where}"}}'

    def convert(key, item, stack):
        modifier = ','.join([function('set_item', f'item:"{item}"'), data(FREE_RUNE).replace(': false', ': 0b'),
                             function('set_components', 'components:' + snbt({**NO_EGG, 'minecraft:max_stack_size': stack}))])
        return f'$execute if items $(where) *[custom_data~{{rune:{{id:"{key}"}}}}] run return run item modify $(where) [{modifier}]'
    return {
        '$ATTACK_CRITERIA': json.dumps(away), '$ATTACK_NAMES': json.dumps(list(away)),
        '$ATTACK_AWAY': read_criteria('attack', 'away', away),
        '$DEALT_CRITERIA': json.dumps(dealt), '$DEALT_NAMES': json.dumps(list(dealt)),
        '$ATTACK_DEALT': read_criteria('dealt', 'dealt', dealt),
        '$MONSTER': json.dumps(killed(version, '#runes:monsters')), '$DROP_CHANCE': SETTINGS['drop_chance_percent'],
        '$EFFECT_SCORES': '\n'.join(f'scoreboard objectives add runes.{e} dummy\nscoreboard objectives add runes.{e}_damage dummy\n'
                                    f'scoreboard objectives add runes.{e}_waiting dummy'
                                    for e in EFFECTS),
        '$DATA': '\n'.join(constants), '$GIVE_ALL': '\n'.join(f'loot give @s loot runes:{key}' for key in SETTINGS['runes']),
        '$EFFECT_TICKS': '\n'.join(ticks), '$PICK_EFFECT': '\n'.join(pick),
        '$DELIVER': '\n'.join(
            f'execute if score @s runes.{e}_waiting matches 1.. store result storage runes: hit.amount double 0.01 '
            f'run scoreboard players get @s runes.{e}_waiting\n'
            f'execute if score @s runes.{e}_waiting matches 1.. run data modify storage runes: hit.name set value "{e}"\n'
            f'execute if score @s runes.{e}_waiting matches 1.. run function runes:effect/hurt with storage runes: hit\n'
            f'scoreboard players set @s runes.{e}_waiting 0' for e in EFFECTS),
        '$BASE_STATS': '\n'.join(base), '$SUMS': '\n'.join(sums), '$APPLY': '\n'.join(apply),
        '$SPACE_ONE': space(1), '$SPACE_TWO': space(2), '$TENRYU_MODIFIER': tenryu_modifier,
        '$ITEM_MODIFIER': '[' + numbers + ']',
        '$LORE_MODIFIER': '[' + function('set_lore', f'mode:"replace_all",lore:{lore}') + ','
                          + function('set_custom_data', 'tag:{runes_lore:1b}') + ']',
        '$HELD_MODIFIER': function('set_custom_data', 'tag:{runes_rev:0,stats:{$(stat):$(value)}}'),
        '$TELL_STATS': '$tellraw @s ' + tell, '$JUMP': round(SETTINGS['jump_crit_chance'] * 10), '$STAT_NAMES': ', '.join([*BASE, *OPTIONAL]), '$LAST_LEVEL': len(levels),
        '$TITLE': snbt({'text': '\ue001\ue000', 'font': 'runes:screen', 'color': 'white', 'shadow_color': 0}),
        '$CLEAR_SOCKETS': '\n'.join(f'item replace block ~ ~ ~ container.{slot} with minecraft:air' for slot in SOCKETS),
        '$READ_SOCKETS': '\n'.join(f'function runes:table/socket {{slot:{slot}}}' for slot in SOCKETS),
        '$SUM_START': '\n'.join(score(f'sum_{name}', 0) for name in everything),
        '$SUM_ADD': '\n'.join(
            [f'execute store result score #part runes run data get storage runes: one.components."minecraft:custom_data".rune.{stat}\n'
             f'scoreboard players operation #sum_{stat} runes += #part runes' for stat in STATS]
            + [f'execute if data storage runes: one.components."minecraft:custom_data".rune{{effect:"{e}"}} run {score(f"sum_{e}", 1)}'
               for e in EFFECTS]),
        '$SUM_SAVE': '\n'.join(f'execute store result storage runes: sum.{name} int 1 run scoreboard players get #sum_{name} runes'
                               for name in everything),
        '$SOCKETED': data({'socketed': True, 'wild_slot': False, 'fresh': False}).replace(': false', ': 0b'),
        '$IN_WILD_SLOT': data({'socketed': True, 'wild_slot': True, 'fresh': False}).replace(': false', ': 0b'),
        '$FRESH': data({'socketed': True, 'wild_slot': True, 'fresh': True}), '$FREE': free,
        '$OWN': in_inventory('{socketed:1b,wild_slot:0b}', free), '$OWN_WILD': in_inventory('{wild_slot:1b}', free),
        '$ONE': function('set_count', 'count:1'),
        '$OLD_IN_INVENTORY': '\n'.join(old(f'entity @s container.{slot}') for slot in range(36)),
        '$OLD_IN_TABLE': '\n'.join(old(f'block ~ ~ ~ container.{slot}') for slot in (*SOCKETS, OLD, NEW)),
        '$CONVERT': '\n'.join([*(convert(key, rune['base_item'], STACK) for key, rune in SETTINGS['runes'].items()),
                                convert('wild', WILD_ITEM, 1)]),
        '$FILL': '\n'.join([fill(slot) for slot in unused]
                           + [fill(slot, 'if score #sword runes matches 0 ') for slot in (INFO, *SOCKETS)]
                           + [fill(NEW, 'if score #new runes matches 0 ')]),
        '$FILLER': part('empty', 'tooltip_display={hide_tooltip:1b}'),
        '$BUTTON': part('reroll', f'custom_name={snbt(text("Reroll", COLORS["wild"]))}',
                        f'lore={snbt([text(f"Costs {cost} amethyst shards", "#8FA6AD"), text("Then take the old or the new one", "#8FA6AD")])}',
                        'tooltip_style="runes:wild"'),
        '$INFO_ITEM': part('info', f'custom_name={snbt(text("Your weapon", "#F2DFB0"))}', f'lore={snbt(sheet)}'),
        '$TEXTS': '\n'.join(info), '$COST': cost, '$COST_MINUS_ONE': cost - 1,
        '$BAD_CHANCE': SETTINGS['wild_rune']['bad_stat_chance_percent'],
        '$NAMES_A': len(names[0]) - 1, '$NAMES_B': len(names[1]) - 1, '$WILD_ITEM': wild,
    }


def add_sources(version, files, loot):
    """Monsters and chests that give a certain rune: one advancement each, which calls one function."""
    triggers = {
        'monsters': lambda name: {'trigger': 'minecraft:player_killed_entity',
                                  'conditions': {'entity': killed(version, name)}},
        # When a player is the first to open the chest
        'chests': lambda name: {'trigger': 'minecraft:player_generates_container_loot',
                                'conditions': {'loot_tables' if at_least(version, NEW_LOOT_KEYS) else 'loot_table': name}}}
    for group, trigger in triggers.items():
        for name, spec in SETTINGS[group].items():
            if spec['gives'] not in loot:
                raise ValueError(f'settings.json: {name} gives {spec["gives"]!r}, which is no rune or rarity')
            path = f'{group}/' + name.split(':')[-1].removeprefix('chests/')
            files[f'data/runes/advancement/{path}.json'] = to_json({
                'criteria': {'it': trigger(name)}, 'rewards': {'function': f'runes:{path}'}})
            files[f'data/runes/function/{path}.mcfunction'] = (
                f'advancement revoke @s only runes:{path}\n'
                'execute store result score #roll runes run random value 1..100\n'
                f'execute if score #roll runes matches ..{spec["chance_percent"]} '
                f'run function runes:found {{loot:"{spec["gives"]}"}}\n').encode()


def datapack(version):
    """The finished datapack as {path: bytes}."""
    runes = {key: rune_components(key) for key in SETTINGS['runes']}  # first, because it explains mistakes
    values = words(version)
    files = ADDON.datapack(version, values)
    folder = 'data/runes/loot_table/'
    for key, components in runes.items():
        files[f'{folder}{key}.json'] = to_json(loot_table(SETTINGS['runes'][key]['base_item'], components))
    files[f'{folder}table.json'] = to_json(loot_table('minecraft:barrel', TABLE))
    files[f'{folder}dust.json'] = to_json(loot_table(DUST_ITEM, DUST))
    rarities = list(SETTINGS['drop_weights'])
    pools = {'any': rarities, **{rarity: [rarity] for rarity in rarities}}
    for name, included in pools.items():
        files[f'{folder}{name}.json'] = to_json(drops(included))
    add_sources(version, files, {*pools, *SETTINGS['runes']})
    if at_least(version, NEW_LOOT_KEYS):
        for path in [p for p in files if p.startswith((folder, 'data/runes/predicate/'))]:
            files[path] = to_json(rename_loot_keys(json.loads(files[path])))
    for name, recipe in recipes().items():
        files[f'data/runes/recipe/{name}.json'] = to_json(recipe)
    unlocks = {'amethyst': unlock('minecraft:amethyst_shard', ['table', 'wild']),
               'dust': unlock(DUST_ITEM, [f'make_{key}' for key in SETTINGS['runes']]),
               'wild': unlock(WILD_ITEM, ['break_wild'])}
    unlocks.update({key: unlock(rune['base_item'], [f'break_{key}', f'copy_{key}'])
                    for key, rune in SETTINGS['runes'].items()})
    for name, advancement in unlocks.items():
        files[f'data/runes/advancement/recipes/{name}.json'] = to_json(advancement)
    return files


if __name__ == '__main__':
    raise SystemExit(run(__doc__, ADDON, datapack))

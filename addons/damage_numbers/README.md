# Damage numbers

Shows how much damage you do, above everything you hit. Works with every weapon, on Minecraft
**1.21.9 and newer**, without mods.

| Crit level | Looks like |
|---|---|
| 0, a normal hit | white |
| 1 | gold |
| 2 | orange |
| 3 | red |
| 4 | red with `!` |
| 5 | red with `!!` |
| 6 and more | red with `!!!` |

With the [runes](../runes/README.md) addon, weapons with stats get their level from their crit chance,
like in Warframe, plus one for hitting while you fall. For everything else, Minecraft's own crit from
hitting while you fall is level 1.
Higher damage makes the number bigger.

The look can show the damage instead: white, gold from 6, orange from 12, red from 20, `!` from 40,
`!!` from 80 and `!!!` from 150.
Switch it for the whole server, with cheats or as an operator:

```mcfunction
/function damage_numbers:by_damage
/function damage_numbers:by_crit
```

- It is the health the target really lost, after its armor. Two damage is one heart.
- A killing hit shows the health the target had left, not the damage beyond that.
- Everyone nearby sees the numbers. Fall damage, fire and fights between mobs show nothing.

## Install

The [setup script](../../README.md#1-install) does everything. By hand: install the normal
TextureGiftos pack, which has the digits, and put `Damage_Numbers_Datapack_….zip` for your version from
[`versions`](versions) in the `datapacks` folder of your world.

## Turn it off and on

```mcfunction
/function damage_numbers:off
/function damage_numbers:on
```

This is for the whole server and needs cheats or an operator.

## Change it

The limits, colours, sizes and marks are in `settings.json`, also what the colour shows in a new
world. The colours are `white`, `gold`,
`orange` and `red`. Then run this in the main project folder:

```bash
python tools/damage_numbers.py
```

## Use it from another datapack

When you hurt a mob, set its score `damage_numbers.crits` to the crit level. Any datapack can also
show its own number, up to 99999, above a mob:

```mcfunction
execute as <mob> at @s run function damage_numbers:show {amount:4830}
```

A mob can also have no numbers for a while, such as when it is invisible, or have them at another height, such as when it is not as tall as it looks:

```mcfunction
execute as <mob> run function damage_numbers:of_mob/hide
execute as <mob> run function damage_numbers:of_mob/show
execute as <mob> run function damage_numbers:of_mob/height {blocks:3.2}
```

The height is counted from its feet, and 0 is the normal place again.

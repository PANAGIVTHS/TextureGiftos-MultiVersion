# Damage numbers

Shows how much damage you do, above everything you hit. Works with every weapon, on Minecraft
**1.21.9 and newer**, without mods.

| Color | Hit |
|---|---|
| white | normal |
| gold | a crit, from hitting while you fall or from a [rune](../runes/README.md) |
| orange | both crits at once |

Higher damage makes the number bigger. From 40 on it gets a `!`, from 80 `!!` and from 150 `!!!`.

The color can show the damage instead: white below 6, gold below 12, orange below 20, then red.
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

Tag a mob with `damage_numbers.crit` when you hurt it, and its number counts as a crit. Any
datapack can also show its own number, up to 99999, above a mob:

```mcfunction
execute as <mob> at @s run function damage_numbers:show {amount:4830}
```

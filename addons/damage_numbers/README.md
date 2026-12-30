# Damage numbers

Shows how much damage you do, above everything you hit. Works with every weapon, on Minecraft
**1.21.9 and newer**, without mods.

| Damage | Looks like |
|---|---|
| 0 to 5 | white |
| 6 to 11 | gold |
| 12 to 19 | orange |
| 20 to 39 | red |
| 40 to 79 | red with `!` |
| 80 to 149 | red with `!!` |
| 150 and more | red with `!!!` |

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

The limits, colours, sizes and marks are in `settings.json`. The colours are `white`, `gold`,
`orange` and `red`. Then run this in the main project folder:

```bash
python tools/damage_numbers.py
```

## Use it from another datapack

Any datapack can show its own number, up to 99999, above a mob:

```mcfunction
execute as <mob> at @s run function damage_numbers:show {amount:4830}
```

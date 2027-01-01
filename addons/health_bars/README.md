# Health bars

A bar above every mob you hurt, on Minecraft **1.21.9 and newer**, without mods. It matches the
[damage numbers](../damage_numbers/README.md), but works without them.

- The white part is the health the mob just lost. It shrinks away after a moment.
- The bar follows the mob and disappears 5 seconds after it was last hurt.
- Players, the ender dragon and the wither have no bar.
- A mob killed by the very first hit does not get one.

## Install

The [setup script](../../README.md#1-install) does everything. By hand: install the normal
TextureGiftos pack, which has the bar, and put `Health_Bars_Datapack_….zip` for your version from
[`versions`](versions) in the `datapacks` folder of your world.

## Turn it off and on

```mcfunction
/function health_bars:off
/function health_bars:on
```

This is for the whole server and needs cheats or an operator.

## Change it

In `settings.json`:

| Setting | Meaning |
|---|---|
| `seconds_shown` | How long a bar stays after the last hit |
| `most_at_once` | The most bars at the same time. More of them slow the server down |
| `size` | Size of the bar |
| `blocks_above_eyes` | How high above the eyes it floats |
| `hidden_for` | Mobs that never get a bar |

Then run this in the main project folder:

```bash
python tools/health_bars.py
```

## Use it from another datapack

A mob can have no bar for a while, such as when it is invisible, or have it at another height, such as when it is not as tall as it looks:

```mcfunction
execute as <mob> run function health_bars:of_mob/hide
execute as <mob> run function health_bars:of_mob/show
execute as <mob> run function health_bars:of_mob/height {blocks:3.2}
```

The height is counted from its feet, and 0 is the normal place again.

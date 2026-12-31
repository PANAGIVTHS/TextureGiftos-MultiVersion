# Dragonslayer

A huge, slow sword that starts as a heap of iron and gets stronger with every boss it kills. For
Minecraft **1.21.9 and newer**, without mods. Needs the [runes](../runes/README.md) and
[Tenryū](../tenryu/README.md) addons.

## Install

The setup script in the main project folder does everything, also for a server folder:

```bash
python tools/setup.py "C:/Users/YOU/AppData/Roaming/.minecraft" "My World"
```

Every player needs the normal [TextureGiftos pack](../../versions) for the looks.

## Recipes

| Item | Pattern | Ingredients |
|---|---|---|
| Heap of Iron | `BIB` `ILI` `BIB` | B iron block, I iron ingot, L lodestone |
| Struggler’s Grip | `III` `CSC` `_R_` | I iron ingot, C iron chain, S nether star, R exposed lightning rod |
| Dragonslayer | `__H` `EH_` `GE_` | H Heap of Iron, E [Echothyst](../tenryu/README.md#recipes), G Struggler’s Grip |

`_` is an empty slot.

## Making it stronger

Kill each of these once **with the sword**: Elder Guardian, Warden, Wither, Ender Dragon. The order
does not matter, and the tooltip shows which ones are done.

- The last hit must come from the sword: a normal hit, a crit, the wide cut, or burning, poison and
  withering from its runes while you hold it.
- The same boss counts only once. The kills belong to the sword, not to the player.

| Bosses killed | Damage | Crit chance | Crit damage | Hits per second |
|---|---|---|---|---|
| 0 | 12 | 20% | 1.8x | 0.8 |
| 1 | 13.5 | 24% | 1.8x | 0.8 |
| 2 | 15 | 28% | 1.8x | 0.8 |
| 3 | 16.5 | 31% | 1.8x | 0.8 |
| 4 | 18 | 35% | 1.8x | 0.8 |

## Its tooltip

An eclipse over the sword. With every boss the sun closes a bit more, one of the four small suns below
lights up and the blade gets bloodier. Damage, crit chance and speed include the runes. Swords made before
this tooltip existed get it as soon as you hold them. Enchantments work but are not shown in it.

## Enchanting

Use an anvil with enchanted books, or an enchanting table. It takes the enchantments of swords, such as
Knockback, Fire Aspect, Looting and Sharpness. Normal axes stay as they are.

- Knockback and Fire Aspect also work on everything the wide cut hits, with two exceptions: other players
  and the Ender Dragon only get them when you hit them directly.
- Hold a Dragonslayer from before this change in your hand once. Then it can be enchanted too, and keeps
  its bosses, runes and enchantments.
- Sweeping Edge does nothing on it. Only 1.21.9 and 1.21.10 let you add it.

## Wide cut

A hit with the fully charged sword also hits everything else in a cone of 160° in front of you, as hard as the first mob. Each
mob gets its own crit and effects. Your pets are safe.

- It reaches as far as the sword itself, 4.6 blocks in survival and 6.6 in creative, and always at least
  1.5 blocks past the mob you hit. So hitting the first mob of a group from far away also cuts the ones
  around it. Change this with `blocks_past_the_mob` in `settings.json`.
- Without the full charge there is no cut and no slash: only the mob you hit gets hurt. Charging takes
  1.25 seconds and starts again with every swing, also one that hits nothing.
- The sword also reaches 1.6 blocks further than others.
- A swing that hits nothing cannot cut: Minecraft does not tell datapacks about it.

### Its look

There are two: `steel`, a light grey slash, and `ink`, a black and white brush stroke. Switch for the
whole server with cheats, or change `look` in `settings.json`:

```mcfunction
/function dragonslayer:look {name:"ink"}
```

To add one, put 7 pictures named `cut_NAME0` to `cut_NAME6` into `resourcepack/`, like the others.

With cheats on, `/function dragonslayer:give` gives you everything.

Inside, the sword is the music disc `11`, because Minecraft decides by the kind of item what can be
enchanted. So real discs `11` take these enchantments in an anvil too.

## Changing it

- Names, lore, recipes and the wide cut: `settings.json` here, then `python tools/dragonslayer.py`. The four
  bosses have pictures in the tooltip, so others need new art.
- The tooltip art is in `resourcepack/`. After changing it, run `python tools/build_pack.py`. When you change
  its text or the item inside, raise `TOOLTIP_VERSION` in `tools/dragonslayer.py` so that existing swords get it too.
- Stats: `dragonslayer_0` to `dragonslayer_4` in `addons/runes/settings.json`, then
  `python tools/runes.py` and `python tools/dragonslayer.py`. To try something in the game first:
  `/function runes:base {weapon:"dragonslayer_4",stat:"damage",value:25}`

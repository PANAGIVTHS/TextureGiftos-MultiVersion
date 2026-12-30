# Tenryū’s Shriek

A living katana you can craft in survival. No mods needed. Works on Minecraft **1.21.9 and newer**
(older versions lack an ingredient), with or without the TextureGiftos pack.

## Install

Open [`versions`](versions), pick your exact Minecraft version and download both ZIPs:

1. `Tenryu_Resourcepack_….zip` goes in `.minecraft/resourcepacks/`. Turn it on in the game.
2. `Tenryu_Datapack_….zip` goes in the `datapacks` folder of your world. Reopen the world.

On a server only the server needs the datapack, but every player needs the resource pack.

## Recipes

| Item | Pattern | Ingredients |
|---|---|---|
| Echothyst | `EE_` `AEE` `AAA` | E echo shard, A amethyst shard |
| Aogane | `NN_` `CNN` `CCC` | N netherite scrap, C Echothyst |
| Shrieker’s Grip | `_Y_` `ESE` `_R_` | Y eye of ender, E echo shard, S sculk shrieker, R oxidized lightning rod |
| The bare sword | `__A` `_AS` `HT_` | A amethyst shard, S nether star, H Shrieker’s Grip, T ghast tear |
| Saya of Silence | `_NM` `NMF` `M__` | N netherite scrap, M Aogane, F feather |

`_` is an empty slot. To finish the sword, hold it with the Saya of Silence in your left
hand and right-click.

## Using it

- **Draw or seal:** sneak and right-click.
- **Hollow Crescent:** hold right-click with the drawn sword, then let go. It hurts
  everything in its path except you and your pets.
- The sword can stay drawn for 20 seconds. Then it seals itself, and resting takes ten
  times as long. You can draw it again once a quarter of its strength is back. Each slash
  costs 4 seconds.
- Enchantments work but are not shown in its tooltip.

With cheats on, `/function tenryu:give` gives you everything.

## Changing it

Names, lore, damage, times and recipes are in `settings.json`. Edit it, then run this in the
main project folder:

```bash
python tools/tenryu.py
```

Add `--version 1.21.11` to build only one version. The normal pack is not touched.

When a new Minecraft version comes out, add it to `pack.json` and to `DATA_FORMATS` in
`tools/tenryu.py`.

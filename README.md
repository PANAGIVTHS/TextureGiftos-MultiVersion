# TextureGiftos

Custom 3D weapons for Minecraft Java **1.20.1 to 26.4.1**. All versions are
built from one set of models in `assets/`.

## Install

1. Download the ZIP for **your exact Minecraft version** from `versions/`.
2. Put it in `.minecraft/resourcepacks/` without extracting it.
3. Enable it in Options → Resource Packs. Turn off any other TextureGiftos pack.

## Get the items

| Item | Name in an anvil | `CustomModelData` |
|---|---|---:|
| Netherite sword, diamond sword | Tenryū’s Shriek | `123001` |
| Netherite sword | Aatrox | `123002` |
| Netherite sword | Guts' Sword | `123003` |
| Netherite sword | Dragonslayer | `123004` |
| Bow | Varus | `123201` |
| Eye of Ender | Ender's Wrath | `123301` |
| Carrot on a stick | Scanner | `123401` |

| Minecraft | Renaming in an anvil | By `CustomModelData` |
|---|---|---|
| 1.20.1 – 1.21.4 | Needs OptiFine or CIT Resewn | Yes |
| 1.21.5 and newer | Yes, no mods needed | Yes |

Without mods the name has to match exactly, but plain letters and lowercase are
fine: `Tenryu's Shriek` and `aatrox` both work.

Commands:

```mcfunction
# 1.20.1 - 1.20.4
/give @s minecraft:netherite_sword{CustomModelData:123004}
# 1.20.5 - 1.21.3
/give @s minecraft:netherite_sword[custom_model_data=123004]
# 1.21.4 and newer
/give @s minecraft:netherite_sword[custom_model_data={floats:[123004]}]
```

On 1.21.4 and newer, any item can use a model directly:
`/give @s minecraft:stick[item_model="mcd:swords/dragonslayer"]`

## Add or move models

Needs Python 3.9 or newer and nothing else. Run these in the project folder.

```bash
# See every model, its names and its IDs
python tools/weapons.py list

# Import a model exported from Blockbench, with its textures
python tools/weapons.py add my_sword.json --name "My Sword" --item netherite_sword

# Put an existing model on another weapon, vanilla or modded
python tools/weapons.py assign guts --item diamond_axe
python tools/weapons.py assign guts --item soulsweapons:guts_sword

# Undo
python tools/weapons.py unassign guts --item diamond_axe
python tools/weapons.py remove my_sword
```

The script finds the textures next to the model (or in `--textures FOLDER`),
fixes their paths, picks a free ID, updates `pack.json` and rebuilds every pack.
If any Minecraft version could not load the result, it says why and changes
nothing.

In Blockbench, export with **File → Export → Export Block/Item Model**. Texture
width and height must be multiples of 16.

Nearly every vanilla item works. Tridents and spyglasses need OptiFine or
CIT Resewn before 1.21.4, and so do modded items. Clocks, compasses, bundles,
spawn eggs and items that are placed as blocks are not supported. Mods that draw
weapons with their own renderer can ignore resource packs.

## Build the packs

```bash
python tools/build_pack.py                    # every version
python tools/build_pack.py --version 1.21.4   # one version
python tools/build_pack.py --check            # look for mistakes, write nothing
```

To make separate packs in which a modded item gets **all** the netherite sword
models, without changing `pack.json`:

```bash
python tools/build_pack.py --weapon soulsweapons:guts_sword
```

They are written to `custom_builds/`. Use one instead of the normal pack.

To add a Minecraft version, add it with its resource pack format to `versions`
in `pack.json`, then build.

## What the build adapts

Files in `assets/` are never changed. For each version the build:

- writes model overrides (up to 1.21.3) or item definitions (1.21.4 and newer);
- writes OptiFine / CIT Resewn rename rules, using item components from 1.20.5;
- allows inventory icons larger than a slot (1.21.6 and newer);
- copies item textures used next to block textures into the block atlas
  (1.21.11 and newer);
- converts `shade` settings (26.3 and newer);
- drops faces that have no texture and trims UVs that run past the texture.

## Tests

```bash
python -m unittest discover -s tests   # generated packs and tools
python tools/test_builds.py            # versions/ is up to date
```

## Not included

The old Elite Power Bow is left out because its models are missing, and so are
the armor trims from the old CustomTrims branch.

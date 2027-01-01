# TextureGiftos

A Minecraft Java resource pack that turns renamed items into custom 3D weapons.
Works on every version from **1.20.1 to 26.4.1**.

- [Play with it](#play-with-it): install the pack and get the weapons
- [Add your own weapons](#add-your-own-weapons): import a model with one command
- [Modded weapons](#modded-weapons): use the models on items from mods
- [Tenryū’s Shriek in survival](#tenryūs-shriek-in-survival): craft it and use its powers
- [Damage numbers](addons/damage_numbers/README.md): see how much damage you do
- [Health bars](addons/health_bars/README.md): see how much health a mob has left
- [Runes](addons/runes/README.md): stats for weapons, and runes that make them stronger
- [Dragonslayer](addons/dragonslayer/README.md): a huge sword that gets stronger with every boss it kills
- [Weapon tooltips](addons/tooltips/README.md): animated tooltips for all the other weapons
- [Mobs](addons/mobs/README.md): 48 fantasy mobs that live in the world, from rats and bandits to nine bosses and a skinwalker that looks like you, for 26.1 and newer
- [If something does not work](#if-something-does-not-work)
- [How the project works](#how-the-project-works): for changing the tools

## Play with it

### 1. Install

**With the setup script** (needs [Python](https://www.python.org/downloads/) 3.9 or newer).
[Download this project](https://github.com/PANAGIVTHS/TextureGiftos-MultiVersion/archive/refs/heads/main.zip),
extract it, close Minecraft, and run this in the project folder with your `.minecraft` folder
and the name of your world:

```bash
python tools/setup.py "C:/Users/YOU/AppData/Roaming/.minecraft" "My World"
```

It finds the right version, installs the resource pack and turns it on. On 1.21.9 and newer it
also adds the addons: [Tenryū’s Shriek](#tenryūs-shriek-in-survival),
[damage numbers](addons/damage_numbers/README.md), [health bars](addons/health_bars/README.md),
[runes](addons/runes/README.md) and [weapon tooltips](addons/tooltips/README.md). On 26.1 and newer it also adds the [mobs](addons/mobs/README.md).
Run `python tools/setup.py` alone and it asks for everything.

To choose the addons, add for example `--addons tenryu,health_bars`, or `--addons none`. Addons
you leave out are removed from that world.

Run the same command again to update: after downloading a newer version of this project, or
after opening the world in a newer Minecraft.

**By hand:**

1. Open the [`versions`](versions) folder and then the folder of **your exact
   Minecraft version**. Download the ZIP.
2. Put the ZIP in `.minecraft/resourcepacks/`. Do not extract it.
3. In the game, open **Options → Resource Packs** and enable it.

### 2. Get a weapon

Rename the item in an anvil, or use its ID in a command.

| Weapon | Item | Name in the anvil | ID |
|---|---|---|---:|
| Tenryū’s Shriek | Netherite or diamond sword | `Tenryu's Shriek` | `123001` |
| Aatrox | Netherite sword | `Aatrox` | `123002` |
| Guts' Sword | Netherite sword | `Guts' Sword` | `123003` |
| Dragonslayer | Netherite sword | `Dragonslayer` | `123004` |
| Varus | Bow | `Varus` | `123201` |
| Old Varus | Bow | `Old Varus` | `123202` |
| Ender's Wrath | Eye of ender | `Ender's Wrath` | `123301` |
| Scanner | Carrot on a stick | `Scanner` | `123401` |

Varus is the bow of the [Dusk Archer](addons/mobs/README.md#the-dusk-archer), with a string and an arrow of purple flames
while you draw. In the offhand it hangs on your back. It needs 1.21.6 or newer. Before that, both names show the old bow.

Ender's Wrath is a necklace you wear in the chestplate slot, in worlds with the [weapon tooltips](addons/tooltips/README.md)
addon (1.21.9 or newer).

**Example, Dragonslayer:** put a netherite sword in an anvil, name it
`Dragonslayer` and take it out.

Renaming needs a mod on older versions:

| Minecraft | Renaming | Names that work |
|---|---|---|
| 1.20.1 to 1.21.4 | Needs OptiFine or [CIT Resewn](#mods-for-renaming-and-glow) | Any name containing it, such as `My Dragonslayer` |
| 1.21.5 and newer | Works without mods | `Dragonslayer` or `dragonslayer` |

**With a command**, no version needs mods. Change the ID to get another weapon:

```mcfunction
# 1.20.1 to 1.20.4
/give @s minecraft:netherite_sword{CustomModelData:123004}

# 1.20.5 to 1.21.3
/give @s minecraft:netherite_sword[custom_model_data=123004]

# 1.21.4 and newer
/give @s minecraft:netherite_sword[custom_model_data={floats:[123004]}]
```

On 1.21.4 and newer you can put a model on any item, even a stick:

```mcfunction
/give @s minecraft:stick[item_model="mcd:swords/dragonslayer"]
```

### Mods for renaming and glow

Tenryū’s Shriek and Aatrox glow in the dark. From 1.21.2 this works without mods.
Before that it needs OptiFine or [Continuity](https://modrinth.com/mod/continuity).

For renaming with Fabric, use the CIT Resewn that fits your version:

| Minecraft | Mod |
|---|---|
| 1.20.1, 1.20.2, 1.21, 1.21.1 | [CIT Resewn](https://modrinth.com/mod/cit-resewn) |
| 1.20.4 | CIT Resewn **1.1.5**. Version 1.2.2 is broken and ignores every pack |
| 1.21.10 and newer | Optional: [CIT Resewn Continuation](https://modrinth.com/mod/cit-resewn-continuation) also accepts names like `My Dragonslayer` |

We found no working CIT Resewn for 1.20.3, 1.20.5, 1.20.6 and 1.21.2 to 1.21.4. Use
the `/give` commands there. The pack follows OptiFine's documentation, but has only
been tested with the Fabric mods.

## Add your own weapons

You need [Python](https://www.python.org/downloads/) 3.9 or newer, and this project on
your computer. Open a terminal in the project folder. If `python` is not found, try
`python3` or `py`.

### Example: a new sword

1. In Blockbench, use **File → Export → Export Block/Item Model** and save it as
   `fire_blade.json`.
2. Put the textures (`.png`) in the same folder. Their width and height must be
   multiples of 16, such as 16×16 or 32×64.
3. Run this with the path to your file:

   ```bash
   python tools/weapons.py add "C:/Users/you/Downloads/fire_blade.json" --name "Fire Blade" --item netherite_sword
   ```

   ```text
     texture 0: assets/mcd/textures/item/swords/blade.png
     texture particle: block/stone (assumed to be a vanilla texture)
   Done:
   swords/fire_blade  (names: Fire Blade)
     netherite_sword              CustomModelData 123005
   Rebuilt every pack in versions/.
   ```

4. Copy the ZIP for your version from `versions/` to `.minecraft/resourcepacks/` and
   press **F3 + T** in the game. A netherite sword named `Fire Blade` now has your model.

If a model does not work in some Minecraft version, the command explains why and
changes nothing.

### More examples

See every weapon with its names and IDs:

```bash
python tools/weapons.py list
```

Put an existing weapon on another item too:

```bash
python tools/weapons.py assign guts --item diamond_axe
```

Take it off that item again:

```bash
python tools/weapons.py unassign guts --item diamond_axe
```

Delete a weapon with its textures:

```bash
python tools/weapons.py remove fire_blade
```

Give a new weapon two names and two items:

```bash
python tools/weapons.py add fire_blade.json --name "Fire Blade" --name "Flame Sword" --item netherite_sword --item mace
```

Nearly every item works, including tools, bows, crossbows, maces and spears. Not
supported are blocks, clocks, compasses, bundles and spawn eggs. Tridents and spyglasses
need OptiFine or CIT Resewn before 1.21.4.

### Make it glow

Copy the texture, erase everything that should **not** glow, and add `_e` to the name:

```text
blade.png      the normal texture
blade_e.png    only the glowing pixels
```

Keep both files next to the model when you run `add`. If the texture is animated, both
need the same `.png.mcmeta` file.

### Change an existing weapon

Edit its files in `assets/mcd/`, or its names and IDs in `pack.json`. Then rebuild:

```bash
python tools/build_pack.py
```

## Modded weapons

Use the item's ID, which **F3 + H** shows in its tooltip, and the mod's `.jar` file:

```bash
python tools/weapons.py assign guts --item soulsweapons:guts_sword --mod-file soulslike-weaponry.jar
```

The `.jar` lets weapons **without** a special name keep their normal look on 1.21.4 and
newer. Before 1.21.4, modded items need OptiFine or CIT Resewn.

To give a modded item **all** the netherite sword models without changing the project:

```bash
python tools/build_pack.py --weapon soulsweapons:guts_sword --like netherite_sword --mod-file soulslike-weaponry.jar
```

This writes complete packs to `custom_builds/`. Use one of them instead of the normal pack.

Some mods draw their weapons in their own way and ignore resource packs.

## Tenryū’s Shriek in survival

With a small datapack, Tenryū’s Shriek becomes a real weapon you can craft, draw and throw a
slash with, on Minecraft 1.21.9 and newer. The looks are already in the normal pack; the
datapack is a separate download. See [addons/tenryu](addons/tenryu/README.md).

## If something does not work

| Problem | Try this |
|---|---|
| The pack is marked as incompatible | Download the ZIP for your exact version |
| Renaming does nothing | Up to 1.21.4 you need [a mod](#mods-for-renaming-and-glow). On newer versions check the spelling |
| My change does not show up | Copy the new ZIP to `resourcepacks` again and press F3 + T |
| Purple and black squares | Turn off other packs, then look for `Unable to bake` or `Missing` in `.minecraft/logs/latest.log` |
| The icon is cut off | CIT Resewn does this on 1.21.6 and newer. Use the exact name, without extra words |
| `Cannot find the texture` | Put the `.png` next to the model, or add `--textures FOLDER` |

## How the project works

Edit `assets/` and `pack.json`. The tools turn them into one ZIP per Minecraft version.

| Path | What it is |
|---|---|
| `assets/` | The models and textures |
| `pack.json` | Which model goes on which item, and the Minecraft versions |
| `addons/tenryu/` | Tenryū’s Shriek for survival: extra art for the pack, and a separate datapack with its own guide |
| `addons/damage_numbers/` | Damage numbers: digits for the pack, and a separate datapack with its own guide |
| `addons/health_bars/` | Health bars: art for the pack, and a separate datapack with its own guide |
| `addons/dragonslayer/` | The Dragonslayer for survival: art for the pack, and a separate datapack with its own guide |
| `addons/tooltips/` | Tooltips of the other weapons: art for the pack, and a separate datapack with its own guide |
| `addons/runes/` | Runes and the rune table: art for the pack, and a separate datapack with its own guide |
| `addons/mobs/` | The mobs: Blockbench files, their behaviour, and a separate datapack with its own guide |
| `tools/setup.py` | Installs the packs for one world |
| `versions/` | The finished packs. Generated, so never edit them |
| `tools/weapons.py` | Command to add and move weapons |
| `tools/build_pack.py` | Command to build the packs |
| `tests/` | Checks for the tools and the packs |

### pack.json

One weapon looks like this:

```json
{
  "model": "swords/guts",
  "names": ["Guts' Sword", "Gut's Sword"],
  "items": {"netherite_sword": 123003}
}
```

- `model`: the file, here `assets/mcd/models/item/swords/guts.json`.
- `names`: the names that work in an anvil.
- `items`: the items that can show it, each with its ID.
- `pulling` (optional): how many files show the bow while it is drawn, here `…_pulling_0.json` and up. Needs 1.21.4.
- `since` and `before` (optional): the first version that can load the file, and the file that older ones get instead.
- `cit_items` (optional): modded items that only get the OptiFine / CIT Resewn rules.

At the top level, `name` is used for the file names and `namespace` is the folder in
`assets/`. `mod_definitions` is written by `--mod-file`, so leave it alone.

### Building

```bash
python tools/build_pack.py                    # every version
python tools/build_pack.py --version 1.21.4   # one version
python tools/build_pack.py --check            # look for mistakes, write nothing
```

To support a new Minecraft version, add it with its resource pack format to `versions`
in `pack.json` and build. If the new version changed how models work, the tools may need
an update too.

For each version, the build:

1. writes the files that pick a model by ID or name (`tools/definitions.py`);
2. adapts copies of the models to that version (`tools/convert.py`);
3. checks the result and stops if something is wrong (`tools/validate.py`).

`tools/tenryu.py`, `tools/damage_numbers.py`, `tools/health_bars.py`, `tools/runes.py`, `tools/dragonslayer.py`, `tools/tooltips.py` and `tools/mobs.py` build the datapacks. `tools/bbmodel.py` reads Blockbench files. `tools/config.py` lists what changed in which Minecraft version. Start there when a new
version breaks something. `tools/vanilla_items.json` holds Minecraft's own item files,
so that items without a special name keep their normal look.

### Tests

```bash
python -m unittest discover -s tests
```

This also fails if `versions/` is out of date. GitHub runs it on every push.

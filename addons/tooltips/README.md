# Weapon tooltips

Animated tooltips for Aatrox, Guts' Sword, Varus, Old Varus, Ender's Wrath and the Scanner. For Minecraft
**1.21.9 and newer**, without mods. Tenryū’s Shriek and the Dragonslayer bring their own.

## Install

The setup script in the main project folder does everything, also for a server folder:

```bash
python tools/setup.py "C:/Users/YOU/AppData/Roaming/.minecraft" "My World"
```

Every player needs the normal [TextureGiftos pack](../../versions) for the looks.

## Using it

Rename the item in an anvil, as in the [main guide](../../README.md#2-get-a-weapon), and put it into your inventory. It
gets its tooltip at once. Weapons you already have get it too, and so do those from a command with the ID.

- **Another name** brings the normal tooltip back.
- **Ender's Wrath** becomes a necklace: right-click with it, or put it into the chestplate slot. It has no armor points
  of its own, but takes the enchantments of a chestplate, such as Protection. It is no longer an eye of ender, so you
  cannot throw it or use it in an end portal. Another name turns it back into one.
- **Enchantments** are listed below the stats, and the frame grows with them. Enchantments of other datapacks work
  but are not shown.
- **Swords** show damage, crit chance and speed with their runes, if the world has the [runes](../runes/README.md)
  addon, and otherwise damage and speed. Sharpness is not part of the damage shown.
- **Bows** show the damage of a fully drawn shot without Power.
- Items you renamed do not stack with the same ones in a chest until those were in your inventory too.
- Lore that a command gave the item is replaced.

## Changing it

- The necklace is drawn in `resourcepack/assets/tooltips/textures/entity/equipment/humanoid/enders_wrath.png`, laid out like
  any chestplate but 4 times as large. What it is made from is under `worn` in `settings.json`.
- Texts and colors: `settings.json` here, then raise `REVISION` in `tools/tooltips.py` so that existing weapons get
  the new ones, and run `python tools/tooltips.py`. Names and IDs come from `pack.json`.
- The art is in `resourcepack/`. After changing it, run `python tools/build_pack.py`. When a tooltip gets
  longer, a few rows in the middle of the frame are repeated, so they must look the same: rows 110 to 117, or 66 to 73
  for Ender's Wrath, which has no picture.

# Runes

Weapons have stats such as crit chance, and runes make them stronger. You find or craft runes and put
them into a weapon at a rune table. This works with Tenryū’s Shriek, every sword and
every axe. For Minecraft **1.21.9 and newer**, without mods. Needs the
[Tenryū addon](../tenryu/README.md).

## Rune table

Craft it from 4 amethyst shards (A), 4 lapis lazuli (L) and a barrel (B): `ALA` `LBL` `ALA`.
Place it and open it.

- Put the weapon in the slot on the left, and up to 8 runes in the slots in the middle.
  Shift-click works.
- The **i** under the weapon shows all its stats.
- Take a rune out again whenever you like. The runes stay in the weapon when you take the weapon.
- Each kind of rune fits only once, and only one wild rune.

## Getting runes

**Find them.** They go straight into your inventory.

| Where | Chance | Rune |
|---|---|---|
| Any monster you kill | 5% | any: 30% common, 50% uncommon, 20% rare |
| Blaze, cave spider, wither skeleton | 5% more | Ember, Venom, Wither |
| Warden, elder guardian, wither, ender dragon | always | a rare one |
| Chest in an ancient city | 25% | a rare one |
| Chest in a nether fortress, end city or trial chamber | 15% | any |

Only the first player to open a chest can find a rune in it.

**Craft them.** All recipes are for a normal crafting table, and the recipe book shows them once you
have the first rune or dust.

- **Break** a rune you do not need: put it alone into the crafting table. You get Rune Dust: 1 for a
  common rune, 2 for an uncommon one, 3 for a rare or wild one.
- **Make** the rune you want from dust and the item that fits it: 4 dust for a common rune, 6 for an
  uncommon one, 8 for a rare one. The order does not matter.
- **Copy** a rune like a smithing template: `DRD` `DFD` `DDD` with 7 diamonds (D), the rune (R) and
  the item that fits it (F). You get 2 runes. Wild runes cannot be copied.

| Rune | Rarity | Effect | Fitting item |
|---|---|---|---|
| Heavy Edge | Common | +10% damage | Iron block |
| Hawk Eye | Uncommon | +25% crit chance | Spyglass |
| Quick Hands | Uncommon | +10% attack speed | Sugar |
| Open Wound | Uncommon | +50% status chance | Cactus |
| Deep Wound | Uncommon | +25% status damage | Fermented spider eye |
| Reckless | Rare | +20% damage, -10% attack speed | Tnt |
| Deep Cut | Rare | +12% crit damage | Diamond |
| Sharp Focus | Rare | +10% crit chance, +8% crit damage | Ender eye |
| Glass Edge | Rare | +16% crit damage, -20% status chance | Tinted glass |
| Light Grip | Rare | +5% attack speed, +12% crit chance | Feather |
| Wild Swing | Rare | +15% attack speed, -15% crit chance | Wind charge |
| Ember | Rare | Hits can burn, +30% status chance | Blaze rod |
| Venom | Rare | Hits can poison, +30% status chance | Poisonous potato |
| Wither | Rare | Hits can wither, +30% status chance | Wither skeleton skull |

## Wild runes

- **Create:** craft 8 amethyst blocks around an echo shard. It gets 2 or 3 random good stats, and
  sometimes a bad one, which makes the good ones 25% stronger.
- **Reroll:** put it in the lower purple slot of the table and click the button. This costs 8
  amethyst shards from your inventory. The new version appears in the upper slot. Take the one you
  want, and the other one is gone.

## Stats

| Base stat | Tenryū sealed | Tenryū drawn | Swords and axes |
|---|---|---|---|
| Damage | 6 | 9 | as in Minecraft |
| Crit chance | 50% | 75% | 10% |
| Crit damage | 1.6x | 1.6x | 1.5x |
| Status chance | 18% | 30% | 10% |
| Hits per second | 1.6 | 1.6 | as in Minecraft |

The [Dragonslayer](../dragonslayer/README.md) has its own stats, which grow with the bosses it kills.

- Every 100% of crit chance is a sure crit level, and the rest is the chance for one more: with 230%
  a hit has level 2 and in 30% of cases level 3. The [damage numbers](../damage_numbers/README.md)
  show the level.
- Every level adds the same amount again: `damage x (1 + level x (crit damage - 1))`. With 10 damage
  and 3x crit damage a normal hit does 10, gold 30, orange 50, red 70 and red `!` 90.
- Runes add percentages to the base stats. The **i** in the table shows both levels your weapon can
  hit with, their damage and how often they come.
- Hitting while you fall adds 100% crit chance, after the runes. So the hit is one level higher. Like
  Minecraft's own crits, this does not work while sprinting.
- Hits that come too fast after the last one do not crit and have no effect.
- The status chance decides if a hit burns, poisons or withers. The weapon needs a rune for it; with
  several, each hit picks one.
- Burning does 100% of the hit over 4 seconds, poison 125% over 5, withering 150% over 6.
- Effects never weaken your hits: while you fight, their damage lands together with your hits.
- The Hollow Crescent hits as hard as a normal hit, with crits and effects.
- With the normal base stats and the strongest runes, Tenryū hits for 34 (gold) or 54 (orange), and one
  level higher while falling.

## Admin commands

They need cheats or an operator, work at once and are saved with the world.

| Command | What it does |
|---|---|
| `/function runes:base {weapon:"tenryu_drawn",stat:"damage",value:12}` | Changes a base stat of a weapon for the whole server |
| `/function runes:base_held {stat:"crit_chance",value:250}` | Changes a base stat of only the item in your hand, even a stick |
| `/function runes:tenryu_level {level:3}` | Ready-made base stats for Tenryū, from 1 to 5 |
| `/function runes:jump_crit {chance:100}` | Changes how much crit chance falling hits add, for all weapons |
| `/function runes:stats_held` | Shows all stats of the item in your hand |
| `/function runes:base_reset {weapon:"tenryu_drawn"}` | Back to normal for one weapon |
| `/function runes:base_reset_all` | Back to normal for all weapons |

- **Weapons:** `tenryu_drawn`, `tenryu_sealed`, `dragonslayer_0` to `dragonslayer_4`, or an item such as `minecraft:netherite_sword`. Any other
  item works too and becomes a weapon for the rune table.
- **Stats:** `damage`, `crit_chance`, `crit_damage`, `status_chance`, `attacks_per_second`, `reach` (blocks
  added), and `jump_crit_chance` for a weapon that should differ from the others.

### Tenryū's levels

Drawn, without runes and with the strongest runes, on the ground. Falling hits are one level higher.

| Level | Damage | Crit chance | Crit damage | Colors without runes | Colors with runes | Hardest hit with runes |
|---|---|---|---|---|---|---|
| 1 (normal) | 9 | 75% | 1.6x | white, gold | gold, orange | 54 |
| 2 | 10 | 130% | 2.3x | gold, orange | orange, red | 131 |
| 3 | 11 | 190% | 2.3x | gold, orange | red, red `!` | 187 |
| 4 | 12 | 245% | 2.4x | orange, red | red `!`, red `!!` | 265 |
| 5 | 13 | 300% | 2.4x | red | red `!!`, red `!!!` | 341 |

To keep a level for new worlds, set `tenryu_level` in `settings.json`.

## Weapons of other addons

Give the item the custom data `{weapon:"my_weapon"}` and add `my_weapon` to `weapons` in
`settings.json`. Or put the stats on the item itself with `/function runes:base_held`.

## Install

The [setup script](../../README.md#1-install) does everything. By hand: install the TextureGiftos
pack, and put the Tenryū datapack and `Runes_Datapack_….zip` for your version from
[`versions`](versions) in the `datapacks` folder of your world.

Install it while the world is closed or the server is stopped. If you used `/reload` instead, close
the world and open it again: Minecraft only loads new damage types when a world is opened.

For testing, with cheats: `/function runes:give` gives every rune, a wild one and a table.

## Changing it

All numbers, drops, recipe costs and runes are in `settings.json`. You can add a rune there. It needs a
fitting item (`fits`), a spawn egg that no other rune uses (`base_item`), and a model with the same name
in `resourcepack/assets/runes`. The spawn egg is only the hidden item behind the rune, and does nothing.
Then run this in the main project folder:

```bash
python tools/runes.py
```

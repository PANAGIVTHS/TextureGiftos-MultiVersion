# Weapon mods: concept

Nothing here is built yet. The pictures are from Minecraft 1.21.11, with example numbers.

Mobs drop mod cards. Put them into a weapon and it gets stronger. There are no ranks, no
capacity and no costs: a card always does what it says.

## Weapons have base stats

Tenryū's Shriek uses the numbers of the Prisma Skana in Warframe, with damage divided by 10:

| Stat | Sealed | Drawn |
|---|---|---|
| Damage | 17 | 26 |
| Crit chance | 28% | 40% |
| Crit damage | 2.2x | 2.2x |
| Status chance | 16% | 26% |
| Attack speed | 1.00 | 1.00 |
| Range | 3 blocks | 3 blocks |

Sealed is the plain weapon. Drawn adds the Incarnon evolutions that guides recommend for it:
Wartime Nerve (+90 damage) and Survivor's Edge (+12% crit chance, +10% status chance). Only the
numbers are used, there is no Incarnon form. Speed 1.00 is a normal Minecraft sword.
The range is ours, not from Warframe.

## Cards

![The five cards](concept/mods_cards.png)

| Card | Rarity | Effect |
|---|---|---|
| Heavy Edge | Common | +60% damage |
| Hawk Eye | Uncommon | +90% crit chance |
| Deep Cut | Rare | +100% crit damage |
| Ember Core | Rare | +60% fire damage, +60% status chance |
| Riven | Riven | Random, see below |

## Modding

![The modding screen](concept/mods_screen.png)

- 8 slots. You drag cards in and out.
- The left side shows the base stats, the right side the weapon with its mods.
- The same card cannot be used twice in one weapon, and only one riven fits.

## Damage

Every bonus is a percentage of the base stat, and bonuses of the same kind are added together:

    stat = base x (1 + bonuses)
    hit  = (damage + elements) x (1 + crit level x (crit damage - 1))

Crit chance can go over 100%. At 121%, every hit is at least crit level 1, and 21% of them are
level 2. The colour of the damage number shows the level:

| Crit level | 0 | 1 | 2 | 3 | 4 | 5 | 6 and more |
|---|---|---|---|---|---|---|---|
| Number | white | gold | orange | red | red `!` | red `!!` | red `!!!` |

## Status effects

The status chance decides if a hit also has an effect. Which one is random, but damage types the
weapon has more of come up more often:

| Type | Effect |
|---|---|
| Slash | Bleeds for 6 seconds and ignores armor |
| Impact | Knocks back and slows |
| Puncture | The target deals less damage |
| Fire | Burns |
| Ice | Slows a lot |
| Electric | Jumps to monsters close by |
| Poison | Damages over time |

Without mods, Tenryū is 70% slash, 15% impact and 15% puncture.

## Rivens

![The riven screen](concept/mods_riven.png)

- **Create:** craft 8 amethyst blocks around an echo shard. You get a finished random riven.
- **Reroll:** always 8 amethyst shards. You see the old and the new stats and keep one.
- It has 2 or 3 good stats and sometimes a bad one, which makes the good ones 25% stronger.
- The name is random and means nothing.

| Stat | Range |
|---|---|
| Damage | 60 to 120% |
| Crit chance | 80 to 160% |
| Crit damage | 70 to 145% |
| Status chance | 50 to 100% |
| Status duration | 50 to 100% |
| Attack speed | 25 to 55% |
| Range | 20 to 50% |
| Slash, impact, puncture | 60 to 120% each |
| Fire, ice, electric, poison | 40 to 80% each |
| Life steal | 3 to 7% |

## To decide

The example build goes from 38 to 518 damage per hit on average. A zombie has 20 health and a
Warden 500, so normal monsters die at once. Either there are stronger monsters with levels, as in
Warframe, or the numbers get smaller.

## Sources

- https://wiki.warframe.com/w/Prisma_Skana
- https://warframe.fandom.com/wiki/Skana_Incarnon_Genesis
- https://overframe.gg/build/481897/skana-prime/skana-incarnon-genesis-general-use/

The numbers come from search results of these pages, not from the pages themselves.

## For later work

`concept/source` has the scripts that draw the cards and screens. They still use paths of the
machine they were written on.

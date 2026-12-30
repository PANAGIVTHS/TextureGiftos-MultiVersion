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

Sealed is the plain weapon. Drawn adds the Incarnon evolutions that guides recommend for it:
Wartime Nerve (+90 damage) and Survivor's Edge (+12% crit chance, +10% status chance). Only the
numbers are used, there is no Incarnon form. Speed 1.00 is a normal Minecraft sword, which hits
1.6 times per second. There are no other stats.

## Cards

![All cards](concept/mods_all.png)

14 cards and the rivens. This picture is drawn; the cards were tested in the game with five of
them. No card uses a combo. The same list is in `concept/mods.json`.

**Damage**

| Card | Rarity | Effect |
|---|---|---|
| Heavy Edge | Common | +60% Damage |
| Reckless | Rare | +150% Damage, -30% Attack Speed |

**Crits**

| Card | Rarity | Effect |
|---|---|---|
| Hawk Eye | Uncommon | +90% Crit Chance |
| Deep Cut | Rare | +100% Crit Damage |
| Sharp Focus | Rare | +45% Crit Chance, +45% Crit Damage |
| Glass Edge | Rare | +150% Crit Damage, -40% Status Chance |

**Attack speed**

| Card | Rarity | Effect |
|---|---|---|
| Quick Hands | Uncommon | +40% Attack Speed |
| Light Grip | Rare | +25% Attack Speed, +40% Crit Chance |
| Wild Swing | Rare | +80% Attack Speed, -40% Crit Chance |

**Status**

| Card | Rarity | Effect |
|---|---|---|
| Open Wound | Uncommon | +90% Status Chance |
| Deep Wound | Uncommon | +90% Status Damage |
| Ember Core | Rare | Hits can burn, +60% Status Chance |
| Venom Core | Rare | Hits can poison, +60% Status Chance |
| Wither Core | Rare | Hits can wither, +60% Status Chance |

## Modding

![The modding screen](concept/mods_screen.png)

The picture still shows range and fire damage, which are gone.

- 8 slots. You drag cards in and out.
- The left side shows the base stats, the right side the weapon with its mods.
- The same card cannot be used twice in one weapon, and only one riven fits.

## Damage

Every bonus is a percentage of the base stat, and bonuses of the same kind are added together:

    stat = base x (1 + bonuses)
    hit  = damage x (1 + crit level x (crit damage - 1))

Crit chance can go over 100%. At 121%, every hit is at least crit level 1, and 21% of them are
level 2. The colour of the damage number shows the level:

| Crit level | 0 | 1 | 2 | 3 | 4 | 5 | 6 and more |
|---|---|---|---|---|---|---|---|
| Number | white | gold | orange | red | red `!` | red `!!` | red `!!!` |

## Status effects

A weapon needs a core card to burn, poison or wither. The status chance decides if a hit does it.
With several cores, each hit picks one.

| Effect | Damage, as part of the hit that caused it | Time |
|---|---|---|
| Flame | 50% | 4 seconds |
| Poison | 75% | 5 seconds |
| Wither | 100% | 6 seconds |

Status damage makes these stronger. The same effect does not stack; a new hit starts it again.

## Rivens

![The riven screen](concept/mods_riven.png)

The picture still shows range and life steal, which are gone.

- **Create:** craft 8 amethyst blocks around an echo shard. You get a finished random riven.
- **Reroll:** always 8 amethyst shards. You see the old and the new stats and keep one.
- It has 2 or 3 good stats and sometimes a bad one, which makes the good ones 25% stronger.
- The name is random and means nothing.

| Stat | Range |
|---|---|
| Damage | 60 to 120% |
| Crit chance | 80 to 160% |
| Crit damage | 70 to 145% |
| Attack speed | 25 to 55% |
| Status chance | 50 to 100% |
| Status damage | 60 to 120% |

## Strongest build

Found by trying every combination (`concept/source/best.py`), for Tenryū drawn, with a perfect
riven: damage, crit chance and crit damage, all at the maximum, and a bad stat that does not matter.

Reckless, Hawk Eye, Deep Cut, Glass Edge, Quick Hands, Light Grip, Wild Swing, Riven

| | No mods | This build |
|---|---|---|
| Damage | 26 | 104 |
| Crit chance | 40% | 156% |
| Crit damage | 2.2x | 11.7x |
| Attack speed | 1.00 | 2.15 |
| Average hit | 38 | 1,838 |
| Damage per second | 62 | 6,323 |

Without a riven the best is 1,857 per second. For the hardest single hit, Quick Hands and Wild
Swing make room for Heavy Edge and Sharp Focus: 2,773 on average, 2,913 at most.

Status is too weak in this version: the best build with all three cores does 3,769 per second.

Minecraft protects a mob for half a second after each hit, so more than 2 hits per second need
our own damage type that ignores this.

## Stronger monsters, and balance at the end

The strongest build does about 100 times the normal damage, and a zombie has 20 health. So monsters get levels: more health and damage, the level next to their health bar, and
better card drops.

All numbers here are a first guess. They are balanced last, when everything works: damage, monster
health and drop chances together.

## Sources

- https://wiki.warframe.com/w/Prisma_Skana
- https://warframe.fandom.com/wiki/Skana_Incarnon_Genesis
- https://overframe.gg/build/481897/skana-prime/skana-incarnon-genesis-general-use/

The numbers come from search results of these pages, not from the pages themselves.

## For later work

`concept/source` has the scripts that draw the cards and screens. They still use paths of the
machine they were written on.

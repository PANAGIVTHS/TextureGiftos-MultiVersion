# Weapon mods: concept

Nothing here is built yet. The pictures are from Minecraft 1.21.11, with example numbers.

Mobs drop mod cards. Put them into a weapon and it gets stronger. There are no ranks, no
capacity and no costs: a card always does what it says.

## Weapons have base stats

Tenryū's Shriek uses the numbers of the Prisma Skana in Warframe. Only the damage is scaled down,
so that the strongest possible hit is about 40:

| Stat | Sealed | Drawn |
|---|---|---|
| Damage | 5 | 8 |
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
| Heavy Edge | Common | +10% Damage |
| Reckless | Rare | +20% Damage, -10% Attack Speed |

**Crits**

| Card | Rarity | Effect |
|---|---|---|
| Hawk Eye | Uncommon | +25% Crit Chance |
| Deep Cut | Rare | +12% Crit Damage |
| Sharp Focus | Rare | +10% Crit Chance, +8% Crit Damage |
| Glass Edge | Rare | +16% Crit Damage, -20% Status Chance |

**Attack speed**

| Card | Rarity | Effect |
|---|---|---|
| Quick Hands | Uncommon | +10% Attack Speed |
| Light Grip | Rare | +5% Attack Speed, +12% Crit Chance |
| Wild Swing | Rare | +15% Attack Speed, -15% Crit Chance |

**Status**

| Card | Rarity | Effect |
|---|---|---|
| Open Wound | Uncommon | +50% Status Chance |
| Deep Wound | Uncommon | +25% Status Damage |
| Ember Core | Rare | Hits can burn, +30% Status Chance |
| Venom Core | Rare | Hits can poison, +30% Status Chance |
| Wither Core | Rare | Hits can wither, +30% Status Chance |

## Modding

![The modding screen](concept/mods_screen.png)

The picture still has old numbers and stats.

- 8 slots. You drag cards in and out.
- The left side shows the base stats, the right side the weapon with its mods.
- The same card cannot be used twice in one weapon, and only one riven fits.

## Damage

Every bonus is a percentage of the base stat, and bonuses of the same kind are added together:

    stat = base x (1 + bonuses)
    hit  = damage, or damage x crit damage if it is a crit

The highest possible crit chance is 71%, so there are no crit levels. The damage numbers keep their
colours: a hit of 40 or more is red with `!`. The Hollow Crescent hits like a normal hit, with mods.

## Status effects

A weapon needs a core card to burn, poison or wither. The status chance decides if a hit does it.
With several cores, each hit picks one.

| Effect | Damage, as part of the hit that caused it | Time |
|---|---|---|
| Flame | 100% | 4 seconds |
| Poison | 125% | 5 seconds |
| Wither | 150% | 6 seconds |

Status damage makes these stronger. The same effect does not stack; a new hit starts it again.

## Rivens

![The riven screen](concept/mods_riven.png)

The picture still has old numbers and stats.

- **Create:** craft 8 amethyst blocks around an echo shard. You get a finished random riven.
- **Reroll:** always 8 amethyst shards. You see the old and the new stats and keep one.
- It has 2 or 3 good stats and sometimes a bad one, which makes the good ones 25% stronger.
- The name is random and means nothing.

| Stat | Range |
|---|---|
| Damage | 8 to 16% |
| Crit chance | 12 to 24% |
| Crit damage | 8 to 16% |
| Attack speed | 6 to 12% |
| Status chance | 20 to 40% |
| Status damage | 15 to 30% |

## Strongest builds

Found by trying every combination (`concept/source/best.py`), for Tenryū drawn with a perfect riven.

| Goal | Cards, plus the riven | Hardest hit | Average hit | Damage per second |
|---|---|---|---|---|
| No mods | | 18 | 12 | 19 |
| Hardest hit | Heavy Edge, Reckless, Hawk Eye, Deep Cut, Sharp Focus, Glass Edge, Light Grip | 41 | 33 | 50 |
| Fast attacks | Heavy Edge, Hawk Eye, Deep Cut, Sharp Focus, Glass Edge, Quick Hands, Light Grip | 36 | 25 | 53 |
| Most damage | Heavy Edge, Hawk Eye, Sharp Focus, Glass Edge, Light Grip, Venom Core, Wither Core | 33 | 24 | 56 |

Without a riven, the hardest hit is 31. The fastest build with the most damage hits about twice per
second, which is as fast as Minecraft lets one mob be hurt.

## Balance at the end

These numbers are calculated, not played. A Warden with 500 health takes about 10 seconds with the
best build, so stronger monsters are a choice and not a need. That and the drop chances are decided
when everything works.

## Sources

- https://wiki.warframe.com/w/Prisma_Skana
- https://warframe.fandom.com/wiki/Skana_Incarnon_Genesis
- https://overframe.gg/build/481897/skana-prime/skana-incarnon-genesis-general-use/

The numbers come from search results of these pages, not from the pages themselves.

## For later work

`concept/source` has the scripts that draw the cards and screens. They still use paths of the
machine they were written on.

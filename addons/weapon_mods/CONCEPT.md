# Weapon mods: concept

Nothing here is built yet. The pictures are from Minecraft 1.21.11, with example numbers.

## The loop

Fight → mobs drop mod cards → rank them up → put them in your weapon → fight harder things.

## Cards

![The five cards](concept/mods_cards.png)

A mod is an item, and its tooltip is the card. The green number is its cost, the diamonds are
its rank. The border shows the rarity. There are no illustrations.

| Card | Rarity | At full rank | Cost, rank 0 to full |
|---|---|---|---|
| Heavy Edge | Common | +60% damage | 4 to 9 |
| Hawk Eye | Uncommon | +90% crit chance | 4 to 9 |
| Deep Cut | Rare | +100% crit damage | 6 to 11 |
| Ember Core | Rare | +60% fire damage, burns for 4 seconds | 6 to 11 |
| Riven | Riven | Random, see below | 6 to 14 |

- **Ranks:** 0 to 5, a riven 0 to 8. The effect grows evenly with every rank.
- **Ranking up** costs experience levels and essence. You get essence by breaking cards you do
  not need.
- **Drops:** hostile mobs drop a common card in about 3% of kills, an uncommon one in 1% and a
  rare one in 0.3%. Bosses always drop one.
- The same card cannot be used twice in one weapon.

## Weapon

![The modding screen](concept/mods_screen.png)

- 8 slots. You drag cards in and out.
- A weapon ranks up from 0 to 30 by dealing damage. Every rank gives 2 capacity, so 60 at most.
- The costs of all cards together must fit into the capacity.
- Only one riven per weapon.
- There are no polarities and no forma.

## Damage

Bonuses of the same kind are added together first, then the kinds multiply:

    damage     = base damage x (1 + damage bonuses)
    fire       = damage x fire bonuses
    crit level = base crit chance x (1 + crit chance bonuses)
    hit        = (damage + fire) x (1 + crit level x (crit damage - 1))

Crit chance can go over 100%. At 130%, every hit is at least crit level 1, and 30% of them are
level 2. The colour of the damage number shows the level:

| Crit level | 0 | 1 | 2 | 3 | 4 | 5 | 6 and more |
|---|---|---|---|---|---|---|---|
| Number | white | gold | orange | red | red `!` | red `!!` | red `!!!` |

The example in the picture: Tenryū's Shriek with 16 damage, 15% crit chance and 1.5x crit
damage goes from 17 to 99 damage per hit on average.

## Rivens

![The riven screen](concept/mods_riven.png)

1. **Create:** craft 8 amethyst blocks around an echo shard. This gives a sealed riven.
2. **Unseal:** it shows a random challenge, such as "kill 20 monsters without being hit" or
   "kill 3 monsters with one slash". Hold it in your left hand while you do it.
3. **Reveal:** it gets a weapon type, 2 or 3 good stats and sometimes a bad one. With a bad
   stat, the good ones are 25% stronger. Its name is made from its stats.
4. **Reroll:** put it in the screen with amethyst shards. The first reroll costs 8, each one
   after that 2 more, up to 32. You see the old and the new version and keep one of them.

| Stat | Range at full rank |
|---|---|
| Damage | 60 to 120% |
| Crit chance | 80 to 160% |
| Crit damage | 70 to 145% |
| Attack speed | 25 to 55% |
| Fire damage | 40 to 80% |
| Life steal | 3 to 7% |

A bad stat is between a quarter and a half as strong, and never makes a weapon useless.

## To decide

- Which weapons can be modded: only the special ones, or every sword, axe and bow?
- Should the numbers use the crit colours above for every weapon, or only for modded ones?
- How strong should it get? The example is about 6 times the normal damage.

## For later work

`concept/source` has the scripts that draw the cards and screens. They still use paths of the
machine they were written on.

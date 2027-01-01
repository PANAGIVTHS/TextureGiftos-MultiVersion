# Mobs

Hostile mobs for Minecraft **26.1 and newer**, without mods. The NPC engine
[NpcsMC](https://github.com/PANAGIVTHS/NpcsMC) (Phantom), which does the thinking and walking, is included.

Six wear our own skin, clothes and weapons, and have the body of a player:

| Mob | Health | How it fights |
|---|---|---|
| Ashen Knight | 36 | Circles behind its shield, then lunges |
| Ashen Archer | 26 | Shoots from a distance and runs when you come close |
| Plague Doctor | 34 | Throws poison, and heals every mob around it |
| Blood Cultist | 18 | The egg makes three. Each one that dies makes the others stronger |
| Shadow Assassin | 28 | Vanishes, appears behind you and stabs. Turn around in time |
| Necromancer | 40 | Raises skeletons and throws soul fire. Its skeletons die with it |

Eight are Blockbench models of our own, each on top of an invisible NPC:

| Mob | Health | How it fights |
|---|---|---|
| Troll | 80 | Smashes, sweeps its club and throws boulders |
| Goblin | 14 | The egg makes three. Steals what you hold and runs: kill it to get that back |
| Werewolf | 60 | Runs on all fours, leaps, and its howl calls others |
| Minotaur | 100 | Charges straight ahead. If it hits a wall, it is stunned and without armour for 3 seconds |
| Stone Golem | 110 | A heap of stones until you come close. Hit it while its chest is open, after both fists come down. Jump over that quake |
| Mimic | 45 | A chest, until you open or hit it. Pulls you in with its tongue |
| The Hollow | 90 | A dead tree. It only moves while nobody looks at it. Do not stare at it from close by either |
| The Ashen King | 300 | A boss. Calls knights, sends fire through the ground. At half of his health his armour bursts, and he gets faster |

## Install

1. Install the [TextureGiftos pack](../../versions), which has their looks, and this datapack. The
   [setup script](../../README.md#1-install) does both. By hand, put `Mobs_Datapack_….zip` for your version from
   [`versions`](versions) in the `datapacks` folder of your world.
2. If NpcsMC is already in that folder, take it out: an older one breaks the mobs. Everything it can do still works.
3. Reopen the world. `/reload` is not enough.

With cheats on, this gives you their spawn eggs. They do not spawn by themselves:

```mcfunction
/function mobs:give
```

They only go for players in survival and adventure mode, and do nothing in Peaceful.

## Change it

| What | Where | Then run |
|---|---|---|
| Looks and animations | `models/*.bbmodel`, in Blockbench | `python tools/mobs.py` and `python tools/build_pack.py` |
| Skins, clothes and capes | `textures/` | `python tools/build_pack.py` |
| Health and damage | `settings.json` | `python tools/mobs.py` |
| Behaviour | `scripts/*.phantom`, see the [guide to the language](https://github.com/PANAGIVTHS/NpcsMC/blob/main/compiler/README.md) | `python tools/mobs.py --scripts PATH_TO_NPCSMC` |

The last command also puts that version of NpcsMC into `engine.zip`, because scripts only work with the engine they were
compiled for.

In Blockbench, every group of a model becomes one moving part, at most 48 units long. Use numbers in keyframes, not
formulas. What an animation does, such as the hit of a blow, is in its effects timeline.

## Limits

- A tick has 50 ms. 10 archers or cultists take about 9 of them, 10 trolls or goblins 12 to 17, 10 werewolves 23.
- The bar of the [health bars](../health_bars/README.md) addon is hidden inside the head of the big ones.
- A goblin that despawns or is removed with a command takes what it stole with it. Kill it with a weapon or `/kill`.
- There is one boss bar, so summon one Ashen King at a time.

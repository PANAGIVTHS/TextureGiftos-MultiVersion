# Mobs

Hostile mobs for Minecraft **26.1 and newer**, without mods. The NPC engine
[NpcsMC](https://github.com/PANAGIVTHS/NpcsMC) (Phantom), which does the thinking and walking, is included.

| Mob | How it is made | Health |
|---|---|---|
| Ashen Knight | An NPC with our own skin, armour, helmet, sword and shield | 36 |
| Troll | Our own Blockbench model and animations, on top of an invisible NPC | 80 |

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
| Skin, armour and cape of the knight | `textures/` | `python tools/build_pack.py` |
| Health and damage | `settings.json` | `python tools/mobs.py` |
| Behaviour | `scripts/*.phantom`, see the [guide to the language](https://github.com/PANAGIVTHS/NpcsMC/blob/main/compiler/README.md) | `python tools/mobs.py --scripts PATH_TO_NPCSMC` |

The last command also puts that version of NpcsMC into `engine.zip`, because scripts only work with the engine they were
compiled for.

In Blockbench, every group of the troll becomes one moving part, at most 48 units long. Use numbers in keyframes, not
formulas. What an animation does, such as the hit of a blow, is in its effects timeline.

## Limits

- 10 trolls take about 12 of the 50 ms a tick has.
- The bar of the [health bars](../health_bars/README.md) addon is hidden inside the head of the troll.

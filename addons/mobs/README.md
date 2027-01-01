# Mobs

Hostile mobs for Minecraft **26.1 and newer**, without mods. The NPC engine
[NpcsMC](https://github.com/PANAGIVTHS/NpcsMC) (Phantom), which does the thinking and walking, is included.

Six wear our own skin, clothes and weapons, and have the body of a player:

| Mob | Health | How it fights |
|---|---|---|
| Ashen Knight | 36 | Circles behind its shield, then lunges. Can be parried, and an axe breaks its guard, see below |
| Ashen Archer | 26 | Shoots on the move, in volleys and as a rain of arrows. Sprints away when you come close, and kicks if it cannot |
| Plague Doctor | 34 | Throws poison and acid, heals hurt mobs around it, and runs from you behind a cloud of fumes |
| Blood Cultist | 18 | The egg makes three. Each one that dies makes the others stronger. Nearly dead, one may blow itself up |
| Shadow Assassin | 28 | Throws knives, vanishes, appears behind you and stabs. Turn around in time |
| Necromancer | 40 | Raises skeletons, throws soul fire, lets bones grow out of the ground and drains your life. Its skeletons die with it |

Ten are Blockbench models of our own, each on top of an invisible NPC:

| Mob | Health | How it fights |
|---|---|---|
| Troll | 80 | Smashes, sweeps its club and throws boulders |
| Goblin | 14 | The egg makes three. Throws stones, rolls away from blows, steals what you hold and runs: kill it to get that back |
| Werewolf | 60 | Circles on all fours, leaps and bites. Its howl calls others, and it licks its wounds if you let it |
| Minotaur | 100 | Charges straight ahead. If it hits a wall, it is stunned and without armour for 3 seconds. Below 30 health it charges twice |
| Stone Golem | 110 | A heap of stones until you come near. Throws rocks and a beam of fire. Hit it while its chest is open, after both fists come down. Jump over that quake |
| Mimic | 45 | A chest, until you open or hit it. Pulls you in with its tongue, spits coins and slams down on you |
| The Hollow | 90 | See below |
| Skinwalker | 70 | Looks like a player, until it does not. See below |
| The Ashen King | 600 | A boss. Calls knights, thrusts, and sends pillars of fire out of the ground. At half of his health his armour bursts, and he gets faster |
| The Dusk Archer | 400 | A boss with a bow as tall as he is. See below |

### Knights and their king

- **Parry:** a knight's sword glints 8 ticks (0.4 seconds) before it lands. Raise your shield after the glint, not before, and
  the knight staggers for 2 seconds: its guard is down, and your hits do half as much again. Holding the shield up
  only blocks, and flicking it does not count.
- **Axe:** one hit on a raised shield knocks it aside for 5 seconds. That hit itself does little damage.
- **The king:** only his thrust can be parried, and it glints too. His other blows have to be dodged.
- **Turns:** in the king's fight, only two attack at a time: he and one knight, or two knights while he is not close to
  you. The others circle with their shields up.

### The Dusk Archer

A string and an arrow of purple flames appear while he draws. Each hit leaves a mark for 6 seconds, and the third one bursts.

| Attack | What to do |
|---|---|
| One heavy arrow, or three quick ones | They go to where you are running: turn around |
| Seven arrows side by side | Stand between two of them |
| Arrows from the sky | Leave the ring on the ground |
| A piercing shot, along a line you can see | Half a second before it goes off the line turns bright and stays: step out of it |
| A tendril that holds you for 2 seconds | Jump aside, or block it with a shield |
| Blades of the bow, and a flip backwards | When you are close. He shoots as soon as he lands |

At half of his health the bow takes over: single shots become three, and his tricks come sooner. He drops a bow called
Varus, which looks like his own.

### Who stays

All of them stay where they are, however far you go. Each kind can be switched to despawn when nobody is within 96 blocks.
It then leaves no loot, and a goblin takes what it stole with it. Run the same command again to switch back:

```mcfunction
/function mobs:despawn/goblin
```

`mobs:despawn/all_on` and `mobs:despawn/all_off` do it for everyone. `"despawns": true` in `settings.json` makes it the
default of a kind in new worlds.

### The Hollow

It looks like a dead tree, and only moves while nobody looks at it. Every time it is closer, in another pose, until it
stands behind you.

**While it stalks you**

- **Windows:** in a house, it finds the real windows around you, looks in through one, and takes another one next time.
  Upstairs, it climbs the wall. If you look back for too long, it hits the glass.
- **Doors:** it knocks. Sometimes the door opens by itself a little later, and it stands a few steps back.
- **Trees and ceilings:** it leans out from behind trunks. In high rooms and caves it hangs above you, and lets go when you look up.
- **Light:** it puts out torches and lanterns near you (they drop). It stays at least 9 blocks away from a light in your hand.
- **Your bed:** if you sleep near it, it may wake you, and be gone a moment later.
- **Your home:** it remembers where you live, and may wait inside while you are out.
- **Sounds:** steps behind you that stop just after yours, and voices it has learned. Cats hiss and dogs growl at it.
- **If you keep looking** from far away, it may grin, or everything goes dark and it is somewhere else.

**When it hunts you**

It hunts you when you glance at it too often, stare at it for a few seconds, hit it or touch it. Then it breaks doors and
windows, runs bent over under low ceilings, squeezes through gaps one block high and pulls you down from pillars.
To get away, break its line of sight, move and sneak: it goes where it saw you last, listens, and gives up sooner.
Badly hurt, it flees into the dark to heal. Hit it on the way, and it turns around.

**When it kills somebody**

It eats, drags the body to the darkest spot under the trees it can find, and buries it there. For 3 minutes it is only a tree, unless
you hit it. It remembers its last 6 victims, and starts closer to them. The body is only for show: your items drop as always.

With the game rule `mob_griefing` off, it breaks nothing, opens no doors and puts out no lights.

### The Skinwalker

It grows somebody's head, folds up, and then it is that player: same skin, name, armour and item in the hand. It copies
somebody who is far away from you if it can, otherwise you.

Then it acts like a player. It runs up to you and crouches to say hello, copies your crouching and jumping, punches you and
runs, hits trees, throws you a present, writes in the chat, or runs ahead and waits for you to follow.

**What gives it away:** its steps make no sound, trees do not break when it hits them, its bones crack now and then, and
wolves growl and cats hiss at it.

It takes the skin off when you hit it three times, when you turn your back on it while it is close (after about 25 seconds), or
after 75 seconds near you. Nearly dead, it runs off and comes back as a player. If it kills you, it takes your skin,
and waits where you died.

It drops the head it wore half of the time. In `settings.json`, `patience` is the number of seconds, and `chats` how often it
writes, from 0 to 1.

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

They attack whoever they see, and notice you behind their back when you are near. They only go for players in survival and adventure mode, and do nothing in Peaceful.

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
formulas. What an animation does, such as the hit of a blow, is in its effects timeline. Of the animations `death`,
`death2` and so on, one is picked at random.

These numbers in `settings.json` are for models only, in blocks unless it says otherwise:

| Setting | Meaning |
|---|---|
| `box` | Width, and height above the ground, of the invisible cube that takes hits. It should cover the chest |
| `legs` | The same for a second cube, for tall and thin mobs |
| `hitbox`, `walks_as` | Size of the body and of what walks, compared to a player. They decide where it fits through |
| `bar` | Height of the health bar and damage numbers |

## Limits

- A tick has 50 ms. 10 archers or golems take 11 to 14 of them, 10 werewolves 18 and 10 Hollows 20.
- In spectator mode you can see the cubes that take the hits, as faint boxes.
- A goblin that despawns or is removed with a command takes what it stole with it. Kill it with a weapon or `/kill`.
- Each boss has one boss bar, so summon one Ashen King and one Dusk Archer at a time.

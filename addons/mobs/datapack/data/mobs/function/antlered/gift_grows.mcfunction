loot spawn ~ ~0.5 ~ loot mobs:antlered_gift
effect give @p[gamemode=!creative,gamemode=!spectator,distance=..8] regeneration 8 1
effect give @p[gamemode=!creative,gamemode=!spectator,distance=..8] absorption 60 1
execute rotated 0 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
execute rotated 30 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
execute rotated 60 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
execute rotated 90 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
execute rotated 120 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
execute rotated 150 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
execute rotated 180 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
execute rotated 210 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
execute rotated 240 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
execute rotated 270 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
execute rotated 300 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
execute rotated 330 0 positioned ^ ^ ^1 run particle minecraft:happy_villager ~ ~0.1 ~ 0.05 0.02 0.05 0 2
particle minecraft:firefly ~ ~0.8 ~ 0.9 0.5 0.9 0 16
particle minecraft:cherry_leaves ~ ~2 ~ 0.8 0.3 0.8 0 24
particle minecraft:block{block_state:"minecraft:moss_block"} ~ ~0.1 ~ 0.4 0.1 0.4 0.1 24
playsound minecraft:block.azalea_leaves.place hostile @a ~ ~ ~ 1.4 0.8
playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 1.5 0.8
title @a[distance=..8] actionbar {text:"The forest is with you",color:"green"}

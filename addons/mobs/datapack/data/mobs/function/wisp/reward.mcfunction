# It kept its word
playsound minecraft:entity.player.levelup hostile @a ~ ~ ~ 0.8 0.7
playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 1.5 0.6
particle minecraft:end_rod ~ ~0.5 ~ 0.5 0.3 0.5 0.05 40
execute rotated ~ 0 run loot spawn ^ ^0.6 ^1 loot mobs:wisp_hoard
execute rotated ~ 0 run loot spawn ^ ^0.6 ^1 loot mobs:wisp_hoard
tag @s add mobs.honest

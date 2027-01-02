# Smoke that heals their own
swing @s offhand
playsound minecraft:block.campfire.crackle hostile @a ~ ~ ~ 1.2 0.7
particle minecraft:campfire_cosy_smoke ~ ~0.9 ~ 1.4 0.3 1.4 0.005 24
particle minecraft:end_rod ~ ~1 ~ 1.4 0.6 1.4 0.01 12
execute as @e[type=mannequin,tag=mobs.pilgrim,distance=..6] run function mobs:more/heal {by:35,to:90}
effect give @e[type=mannequin,tag=mobs.pilgrim,distance=..6] resistance 5 1

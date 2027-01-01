# Heals the one of them who is hurt
swing @s offhand
playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 1 0.8
effect give @e[type=mannequin,tag=mobs.pilgrim,distance=..10] instant_health 1 0
effect give @e[type=mannequin,tag=mobs.pilgrim,distance=..10] regeneration 5 1
execute at @e[type=mannequin,tag=mobs.pilgrim,distance=..10] run particle minecraft:heart ~ ~2 ~ 0.3 0.2 0.3 0 3

# Heals the one of them who is hurt
swing @s offhand
playsound minecraft:block.amethyst_block.chime hostile @a ~ ~ ~ 1 0.8
execute as @e[type=mannequin,tag=mobs.pilgrim,distance=..10] run function mobs:more/heal {by:50,to:90}
execute at @e[type=mannequin,tag=mobs.pilgrim,distance=..10] run particle minecraft:heart ~ ~2 ~ 0.3 0.2 0.3 0 3

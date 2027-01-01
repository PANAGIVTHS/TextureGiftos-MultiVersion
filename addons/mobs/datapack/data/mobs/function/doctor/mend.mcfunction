# Everyone on its side around it heals
swing @s offhand
playsound minecraft:block.brewing_stand.brew hostile @a ~ ~ ~ 1.4 0.7
effect give @e[type=mannequin,tag=mobs.mob,distance=..10] regeneration 6 2
execute at @e[type=mannequin,tag=mobs.mob,distance=..10] run particle minecraft:happy_villager ~ ~1.2 ~ 0.5 0.7 0.5 0 12
particle minecraft:entity_effect{color:[0.4,0.9,0.3,1.0]} ~ ~1 ~ 3 0.4 3 1 80

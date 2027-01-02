# Everyone on its side around it heals
swing @s offhand
playsound minecraft:block.brewing_stand.brew hostile @a ~ ~ ~ 1.4 0.7
# A boss gets a little less out of it
execute as @e[type=mannequin,tag=mobs.mob,tag=!mobs.boss,tag=!mobs.king,tag=!mobs.dusk,distance=..10] run function mobs:more/heal {by:40,to:90}
execute as @e[type=mannequin,tag=mobs.boss,distance=..10] run function mobs:more/heal {by:6,to:75}
execute as @e[type=mannequin,tag=mobs.king,distance=..10] run function mobs:more/heal {by:6,to:75}
execute as @e[type=mannequin,tag=mobs.dusk,distance=..10] run function mobs:more/heal {by:6,to:75}
execute at @e[type=mannequin,tag=mobs.mob,tag=!mobs.hollow,distance=..10] run particle minecraft:happy_villager ~ ~1.2 ~ 0.5 0.7 0.5 0 12
particle minecraft:entity_effect{color:[0.4,0.9,0.3,1.0]} ~ ~1 ~ 3 0.4 3 1 80

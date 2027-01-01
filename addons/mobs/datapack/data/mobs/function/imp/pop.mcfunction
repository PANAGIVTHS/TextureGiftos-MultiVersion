playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.6 1.7
particle minecraft:flame ~ ~1.4 ~ 0.2 0.2 0.2 0.15 45
execute as @e[distance=..2.6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $IMP_POP minecraft:mob_attack
execute as @e[distance=..2.6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run data merge entity @s {Fire:50s}

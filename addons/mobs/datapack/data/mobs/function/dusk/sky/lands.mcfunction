playsound minecraft:entity.arrow.hit hostile @a ~ ~ ~ 1.6 0.6
particle minecraft:crit ~ ~0.4 ~ 1.4 0.2 1.4 0.3 30
execute as @e[distance=..3.1,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $DUSK_RAIN minecraft:mob_projectile by @n[type=mannequin,tag=mobs.dusk]

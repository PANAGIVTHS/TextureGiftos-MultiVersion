# The bow takes the rest of him. Whoever is close is thrown back
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1.2 1.4
playsound minecraft:block.end_portal.spawn hostile @a ~ ~ ~ 0.6 1.6
particle minecraft:dust{color:[0.7,0.3,1.0],scale:3.0} ~ ~2.2 ~ 1.2 1.4 1.2 0 90
particle minecraft:end_rod ~ ~2.2 ~ 0.4 0.8 0.4 0.35 70
execute as @e[distance=..6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $DUSK_BLIGHT mobs:blight by @n[type=mannequin,tag=mobs.dusk]

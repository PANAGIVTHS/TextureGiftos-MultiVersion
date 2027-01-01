particle minecraft:dust{color:[0.45,0.8,0.15],scale:1.4} ~ ~0.06 ~ 0.55 0.01 0.55 0 7
execute as @e[distance=..1.2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:zones/poison

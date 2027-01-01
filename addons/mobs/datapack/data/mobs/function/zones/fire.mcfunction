particle minecraft:flame ~ ~0.15 ~ 0.45 0.05 0.45 0.02 5
particle minecraft:small_flame ~ ~0.4 ~ 0.35 0.2 0.35 0.01 2
execute as @e[distance=..1.1,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:zones/burn

# What his horse leaves behind when it burns
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
particle minecraft:soul_fire_flame ~ ~0.15 ~ 0.35 0.05 0.35 0.005 1
execute if score #beat4 mobs.time matches 0 as @e[distance=..1.1,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $RIDER_EMBERS minecraft:magic

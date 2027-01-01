# As a pool, at it: hurts who stands in it, and that heals her
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
execute if score #beat4 mobs.time matches 0 run particle minecraft:dust{color:[0.5,0.02,0.05],scale:2.4} ~ ~0.08 ~ 0.7 0.01 0.7 0 9
execute if score #beat20 mobs.time matches 0 as @e[distance=..1.5,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:countess/in_blood

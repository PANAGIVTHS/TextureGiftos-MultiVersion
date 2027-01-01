# As whoever is held, at it
scoreboard players remove @s mobs.rooted 1
particle minecraft:dust{color:[0.45,0.1,0.75],scale:1.6} ~ ~0.3 ~ 0.4 0.25 0.4 0 5
execute if score @s mobs.rooted matches ..0 run attribute @s minecraft:jump_strength modifier remove mobs:rooted

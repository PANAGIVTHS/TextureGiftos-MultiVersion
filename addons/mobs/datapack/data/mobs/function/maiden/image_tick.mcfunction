scoreboard players remove @s mobs.state 1
execute if score #beat4 mobs.time matches 0 run particle minecraft:white_smoke ~ ~0.8 ~ 0.3 0.6 0.3 0.01 2
execute if score @s mobs.state matches ..0 run damage @s 50 minecraft:generic_kill

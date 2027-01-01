# As that place, at it: the ground moves first
scoreboard players remove @s mobs.time 1
execute if score #beat4 mobs.time matches 0 run particle minecraft:block{block_state:"minecraft:rooted_dirt"} ~ ~0.1 ~ 0.35 0.03 0.35 0.1 8
execute if entity @s[tag=mobs.spike] if score #beat4 mobs.time matches 0 run particle minecraft:dust{color:[0.7,0.03,0.08],scale:1.4} ~ ~0.1 ~ 0.4 0.05 0.4 0 8
execute if score @s mobs.time matches 1.. run return 0
execute if entity @s[tag=mobs.spike] run function mobs:countess/spike
execute unless entity @s[tag=mobs.spike] run function mobs:wild/root_up
kill @s

# As whoever is held, at them
scoreboard players remove @s mobs.snared 1
execute if score #beat4 mobs.time matches 0 run particle minecraft:block{block_state:"minecraft:mangrove_roots"} ~ ~0.3 ~ 0.3 0.2 0.3 0.1 3
execute if score @s mobs.snared matches 1.. run return 0
attribute @s movement_speed modifier remove mobs:snared
attribute @s jump_strength modifier remove mobs:snared

# As a player on the way to an arena, at them, once a second: beside it, looking at it
scoreboard players remove @s mobs.find_x 1
execute unless loaded ~ ~ ~ unless score @s mobs.find_x matches ..0 run return 0
execute positioned ~ 64 ~ store success score #there mobs.x if entity @e[type=marker,tag=mobs.site,distance=..160]
execute if score #there mobs.x matches 0 unless score @s mobs.find_x matches ..0 run return 0
execute if score #there mobs.x matches 1 positioned ~ 64 ~ at @e[type=marker,tag=mobs.site,distance=..160,limit=1,sort=nearest] positioned ~-32 ~ ~ positioned over motion_blocking_no_leaves run tp @s ~ ~ ~ facing entity @e[type=marker,tag=mobs.site,limit=1,sort=nearest]
execute if score #there mobs.x matches 0 positioned over motion_blocking_no_leaves run tp @s ~ ~ ~
effect clear @s slow_falling
tag @s remove mobs.lands

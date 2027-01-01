# It stands in front of a window that it cannot get past
execute store result score #grief mobs.x run gamerule mob_griefing
execute if score #grief mobs.x matches 0 run return run function mobs:hollow/forget_way
execute unless entity @e[type=marker,tag=mobs.pane,distance=..5] run return run function mobs:hollow/forget_way
kill @e[type=marker,tag=mobs.door,distance=..8]
tag @n[type=marker,tag=mobs.pane,distance=..5] add mobs.door
function mobs:hollow/forget_way
function mobs:hollow/bash

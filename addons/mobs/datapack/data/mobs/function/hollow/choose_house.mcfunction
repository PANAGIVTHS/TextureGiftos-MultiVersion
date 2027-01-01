# Mostly a window. Sometimes the door
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.78} run function mobs:hollow/window/look
execute if entity @e[type=marker,tag=mobs.spot] run return 0
tag @s add mobs.wants_door
function mobs:hollow/find_window
tag @s remove mobs.wants_door
execute unless entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/window/look

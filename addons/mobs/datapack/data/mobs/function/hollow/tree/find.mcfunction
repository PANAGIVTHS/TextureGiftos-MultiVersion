# As it, at whoever it follows: a trunk with room behind it. One direction after another
scoreboard players remove #tries mobs.x 1
execute if score #tries mobs.x matches ..0 run return 0
execute store result storage mobs: spot.yaw int 1 run random value 0..359
function mobs:hollow/tree/line with storage mobs: spot
execute unless entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/tree/find

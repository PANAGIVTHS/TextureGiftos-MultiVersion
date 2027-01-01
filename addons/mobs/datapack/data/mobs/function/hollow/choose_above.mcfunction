# Three or four blocks from them, under the ceiling
execute store result storage mobs: spot.yaw int 1 run random value 0..359
function mobs:hollow/choose_above_at with storage mobs: spot
execute unless entity @e[type=marker,tag=mobs.overhead] run return 0
scoreboard players operation @s mobs.lift = #up mobs.x
tag @s add mobs.hangs

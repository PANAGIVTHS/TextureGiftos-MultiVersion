scoreboard players remove #tries mobs.x 1
execute if score #tries mobs.x matches ..0 run return 0
execute store result storage mobs: spot.yaw int 1 run random value 0..359
execute store result storage mobs: spot.far int 1 run random value 2..16
function mobs:hollow/nest/try_at with storage mobs: spot
execute as @e[type=marker,tag=mobs.spot] at @s unless function mobs:hollow/nest/good run kill @s
execute unless entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/nest/try

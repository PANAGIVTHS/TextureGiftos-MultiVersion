scoreboard players remove #tries mobs.x 1
execute if score #tries mobs.x matches ..0 run return 0
execute store result storage mobs: spot.yaw int 1 run random value 0..359
execute store result storage mobs: spot.far int 1 run random value 12..40
function mobs:hollow/lair/at with storage mobs: spot
function mobs:hollow/lair/try

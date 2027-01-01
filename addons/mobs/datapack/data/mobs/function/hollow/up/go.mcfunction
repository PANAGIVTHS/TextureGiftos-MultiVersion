# It leaves the ground: mobs.lift blocks up
execute store result storage mobs: spot.up int 1 run scoreboard players get @s mobs.lift
tag @s add mobs.up
function mobs:hollow/up/move with storage mobs: spot

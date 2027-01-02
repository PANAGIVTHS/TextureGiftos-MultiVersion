# It is in a hole, or below something that it cannot walk up to. Is there a wall that it can climb? The lowest one
scoreboard players set #best mobs.x 99
execute align xyz positioned ~0.5 ~ ~0.5 rotated 0 0 run function mobs:hollow/haul/side
execute align xyz positioned ~0.5 ~ ~0.5 rotated 90 0 run function mobs:hollow/haul/side
execute align xyz positioned ~0.5 ~ ~0.5 rotated 180 0 run function mobs:hollow/haul/side
execute align xyz positioned ~0.5 ~ ~0.5 rotated 270 0 run function mobs:hollow/haul/side
execute if score #best mobs.x matches 99 run return fail
scoreboard players operation @s mobs.left = #best mobs.x
tag @s remove mobs.to_top
function mobs:hollow/haul/start
return 1

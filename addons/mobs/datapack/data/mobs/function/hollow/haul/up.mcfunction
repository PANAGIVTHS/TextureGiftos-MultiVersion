# As the body: up the pillar with the marker mobs.spot at its foot
execute unless entity @e[type=marker,tag=mobs.spot,distance=..5] run return run function mobs:hollow/haul/too_far
execute as @n[type=marker,tag=mobs.spot] run tag @s add mobs.base
scoreboard players operation @s mobs.left = @n[type=marker,tag=mobs.base] mobs.left
tag @e[type=marker,tag=mobs.base] remove mobs.spot
tag @s add mobs.to_top
function mobs:hollow/haul/start

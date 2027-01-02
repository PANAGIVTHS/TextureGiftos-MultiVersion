# As the body: into the ground, at the marker mobs.spot
execute unless entity @e[type=marker,tag=mobs.spot,distance=..5] run return run function mobs:hollow/haul/too_far
tp @s @n[type=marker,tag=mobs.spot]
execute at @s run function mobs:hollow/haul/dig

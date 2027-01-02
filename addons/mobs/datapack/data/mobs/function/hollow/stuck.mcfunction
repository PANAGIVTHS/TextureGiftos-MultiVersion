# It did not get there in time. If it was not because somebody looked, it stays where it is
execute if entity @s[tag=mobs.watched] run return 0
scoreboard players add @s mobs.state 1
# Where it wants to go is higher up: maybe it can climb there
execute if entity @s[tag=!mobs.up] positioned ~-32 ~2 ~-32 if entity @e[type=marker,tag=mobs.spot,dx=63,dy=40,dz=63] run tag @s add mobs.trapped
# It sneaks, so the way around a house takes a while
execute if entity @s[tag=mobs.at_window] unless score @s mobs.state matches 6.. run return 0
execute unless score @s mobs.state matches 4.. run return 0
# Something is in its way. Nobody sees it, so it finds another way
execute if entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/to_the_spot
execute if entity @e[type=marker,tag=mobs.spot,distance=..1.5] run return run function mobs:hollow/arrive
execute unless entity @s[tag=mobs.up] run function mobs:hollow/nowhere
function mobs:hollow/arrive

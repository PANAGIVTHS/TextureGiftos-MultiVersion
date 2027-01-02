# It goes home now
tag @s remove mobs.homesick
tag @s remove mobs.curious
tag @s remove mobs.stalking
tag @s remove mobs.still
tag @s remove mobs.watched
tag @s add mobs.homing
function mobs:hollow/nowhere
function mobs:hollow/thaw
tag @s remove mobs.busy
execute at @s run function mobs:hollow/gait
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id at @s run function mobs:hollow/pace

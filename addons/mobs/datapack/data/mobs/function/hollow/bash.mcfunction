# Stops, and breaks what is at the nearest marker with mobs.door
tag @s add mobs.bashing
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run function mobs:hollow/stop
function mobs:hollow/anim/bash/play
tag @s add mobs.locked

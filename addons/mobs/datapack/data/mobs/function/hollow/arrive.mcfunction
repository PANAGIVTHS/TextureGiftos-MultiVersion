# It is there. Now it waits, and watches
execute if entity @s[tag=mobs.at_window] if entity @e[type=marker,tag=mobs.spot,distance=..1.5] run function mobs:hollow/to_the_spot
execute if entity @s[tag=mobs.hangs] if entity @e[type=marker,tag=mobs.spot,distance=..1.5] run function mobs:hollow/to_the_spot
execute if entity @s[tag=mobs.at_corner] if entity @e[type=marker,tag=mobs.spot,distance=..1.5] run function mobs:hollow/to_the_spot
kill @e[type=marker,tag=mobs.spot]
tag @s add mobs.arrived
tag @s add mobs.posing
execute store result score @s mobs.wait run random value 90..220
execute if entity @s[tag=mobs.looming] run scoreboard players set @s mobs.wait 90
# Somebody is in the house. It wants to go back to a window soon
execute if entity @s[tag=mobs.around_house,tag=!mobs.at_window,tag=!mobs.at_door] run execute store result score @s mobs.wait run random value 30..80
execute if entity @s[tag=mobs.at_light] run return run function mobs:hollow/light/reach
execute if entity @s[tag=mobs.hangs] at @s run return run function mobs:hollow/up/hang
execute if entity @s[tag=mobs.climbs] at @s run return run function mobs:hollow/up/climb
execute if entity @s[tag=mobs.at_corner] at @s run return run function mobs:hollow/corner/arrive
execute if entity @s[tag=mobs.low] run return run function mobs:hollow/pose
execute if entity @s[tag=mobs.at_window] run scoreboard players add @s mobs.wait 80
execute if entity @s[tag=mobs.at_window,tag=mobs.high] run return run function mobs:hollow/anim/peer_high/play
execute if entity @s[tag=mobs.at_window] run return run function mobs:hollow/anim/peer/play
execute if entity @s[tag=mobs.at_door] run return run function mobs:hollow/anim/knock/play
execute if entity @s[tag=mobs.looming] run return run function mobs:hollow/anim/loom/play
execute if entity @s[tag=mobs.at_tree] if predicate {condition:"random_chance",type:"random_chance",chance:0.5} run return run function mobs:hollow/anim/lean/play
execute if entity @s[tag=mobs.at_tree] run return run function mobs:hollow/anim/lean2/play
function mobs:hollow/pose

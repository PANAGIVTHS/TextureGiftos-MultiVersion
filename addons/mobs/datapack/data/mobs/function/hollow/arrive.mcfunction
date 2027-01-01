# It is there. Now it waits, and watches
execute if entity @s[tag=mobs.at_window] if entity @e[type=marker,tag=mobs.spot,distance=..1.5] run function mobs:hollow/to_the_glass
kill @e[type=marker,tag=mobs.spot]
tag @s add mobs.arrived
tag @s add mobs.posing
execute store result score @s mobs.wait run random value 90..220
execute if entity @s[tag=mobs.looming] run scoreboard players set @s mobs.wait 90
execute if entity @s[tag=mobs.low] run return run function mobs:hollow/pose
execute if entity @s[tag=mobs.at_window] run scoreboard players add @s mobs.wait 80
execute if entity @s[tag=mobs.at_window,tag=mobs.high] run return run function mobs:hollow/anim/peer_high/play
execute if entity @s[tag=mobs.at_window] run return run function mobs:hollow/anim/peer/play
execute if entity @s[tag=mobs.at_door] run return run function mobs:hollow/anim/knock/play
execute if entity @s[tag=mobs.looming] run return run function mobs:hollow/anim/loom/play
function mobs:hollow/pose

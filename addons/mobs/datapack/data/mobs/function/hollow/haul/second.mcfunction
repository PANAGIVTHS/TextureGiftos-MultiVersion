# Every second: it is at the bottom of a hole that it dug, or it got nowhere, and it does not want to stay there
execute if entity @s[tag=mobs.hauls] run return 0
execute if entity @s[tag=mobs.angry] run return run function mobs:hollow/haul/chase
execute if entity @s[tag=mobs.busy,tag=!mobs.trapped] run return 0
execute if score @s mobs.cools matches 1.. if entity @s[tag=!mobs.angry] run scoreboard players remove @s mobs.cools 1
tag @s remove mobs.in_shaft
execute positioned ~-3 ~2 ~-3 if entity @e[type=marker,tag=mobs.shaft,dx=5,dy=20,dz=5] run tag @s add mobs.in_shaft
execute unless entity @s[tag=mobs.trapped] unless entity @s[tag=mobs.in_shaft] run return 0
tag @s remove mobs.trapped
scoreboard players set #chase mobs.x 0
function mobs:hollow/haul/out

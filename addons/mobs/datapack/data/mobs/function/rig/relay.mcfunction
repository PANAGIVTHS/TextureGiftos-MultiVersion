# As a cube that lost health, with #left: its mob takes the same hit from whoever has the tag mobs.hitter
data modify entity @s Health set value 1024f
scoreboard players set #lost mobs.x 10240
execute store result storage mobs: hit.damage double 0.1 run scoreboard players operation #lost mobs.x -= #left mobs.x
scoreboard players operation #hit mobs.id = @s mobs.id
execute as @e[type=mannequin,tag=mobs.mob,distance=..12] if score @s mobs.id = #hit mobs.id run tag @s add mobs.hit
function mobs:rig/relay_as with storage mobs: hit
tag @e[type=mannequin,tag=mobs.hit] remove mobs.hit

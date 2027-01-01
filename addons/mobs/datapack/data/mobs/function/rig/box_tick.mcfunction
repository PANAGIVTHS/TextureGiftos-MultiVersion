# As the cube of a mob, at the mob. Macro: {y}
$tp @s ~ ~$(y) ~
scoreboard players operation @s mobs.seen = #now mobs.time
execute store result score #left mobs.x run data get entity @s Health 10
execute if score #left mobs.x matches ..10239 run function mobs:rig/box_hurt

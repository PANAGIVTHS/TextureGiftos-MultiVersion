# As the cube of a mob, at the mob. Macro: {y}
# The one that was lost came back, and there is a new one already
scoreboard players add #boxes mobs.x 1
execute if score #boxes mobs.x matches 2.. run return run function mobs:rig/box_gone
$tp @s ~ ~$(y) ~
scoreboard players operation @s mobs.seen = #now mobs.time
execute store result score #left mobs.x run data get entity @s Health 10
execute if score #left mobs.x matches ..10239 run function mobs:rig/box_hurt

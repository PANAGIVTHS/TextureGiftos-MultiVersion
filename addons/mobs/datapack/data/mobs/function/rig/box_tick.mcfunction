# As the cube of a mob, at the mob. Macro: {y}
# The one that was lost came back, and there is a new one already
scoreboard players add #boxes mobs.x 1
execute if score #boxes mobs.x matches 2.. run return run function mobs:rig/box_gone
scoreboard players operation @s mobs.seen = #now mobs.time
# Its mob is under the ground or up in the air
execute if score #gone mobs.x matches 1 run return run tp @s ~ ~-9 ~
# New: its sparks should stay in the ground
execute unless score @s mobs.time matches 4.. run scoreboard players add @s mobs.time 1
execute unless score @s mobs.time matches 4.. run return run tp @s ~ ~-9 ~
$tp @s ~ ~$(y) ~
execute store result score #left mobs.x run data get entity @s Health 10
execute if score #left mobs.x matches ..10239 run function mobs:rig/box_hurt

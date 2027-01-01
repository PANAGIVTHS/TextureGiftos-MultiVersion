# Macro: {far}. Where its model is, there it is now
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..6] if score @s phantom.id = #new mobs.id run data modify entity @s NoGravity set value 0b
$execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..6] if score @s phantom.id = #new mobs.id run tp @s ^ ^0.05 ^$(far)
$tp @s ^ ^0.05 ^$(far)
tag @s add mobs.through

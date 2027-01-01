# Macro: {up}. The body and what walks with it
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..4] if score @s phantom.id = #new mobs.id run function mobs:hollow/up/driver
$execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..4] if score @s phantom.id = #new mobs.id run tp @s ~ ~$(up) ~
$tp @s ~ ~$(up) ~

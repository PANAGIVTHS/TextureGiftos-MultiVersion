# As the place to go to, at it
execute as @e[type=zombified_piglin,tag=phantom_driver] if score @s phantom.id = #new mobs.id run tp @s ~ ~ ~
execute as @e[type=mannequin,tag=mobs.mob] if score @s phantom.id = #new mobs.id run tp @s ~ ~ ~

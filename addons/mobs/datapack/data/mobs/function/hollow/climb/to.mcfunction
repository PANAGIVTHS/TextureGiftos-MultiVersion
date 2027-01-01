# Macro: {yaw}
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..6] if score @s phantom.id = #new mobs.id run function mobs:hollow/stop
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..6] if score @s phantom.id = #new mobs.id run function mobs:hollow/up/driver
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..6] if score @s phantom.id = #new mobs.id run tp @s @n[type=marker,tag=mobs.hole]
tp @s @n[type=marker,tag=mobs.hole]
$rotate @n[type=marker,tag=mobs.hole] $(yaw) 0
$rotate @s $(yaw) 0
$execute on passengers run rotate @s $(yaw) 0

# It lets go
tag @s remove mobs.up
tag @s remove mobs.climbs
tag @s remove mobs.hangs
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..4] if score @s phantom.id = #new mobs.id run data modify entity @s NoGravity set value 0b

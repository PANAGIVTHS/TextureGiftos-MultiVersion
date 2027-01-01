tag @s remove mobs.frozen
tag @s remove mobs.locked
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run attribute @s movement_speed modifier remove mobs:frozen

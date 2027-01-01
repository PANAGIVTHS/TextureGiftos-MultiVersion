scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..6] if score @s phantom.id = #new mobs.id run tp @s @n[type=marker,tag=mobs.hole]
tp @s @n[type=marker,tag=mobs.hole]

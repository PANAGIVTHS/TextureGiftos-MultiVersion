# All at once
scoreboard players operation #new mobs.id = @s phantom.id
execute at @s as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run tp @s @n[type=marker,tag=mobs.spot]
tp @s @n[type=marker,tag=mobs.spot]

# The engine raises it again each tick unless what walks lets go of it too
scoreboard players set @s phantom.guard 0
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run scoreboard players set @s phantom.guard 0

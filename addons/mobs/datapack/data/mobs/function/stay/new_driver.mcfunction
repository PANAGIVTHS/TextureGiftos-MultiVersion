# As what walks, at it: the engine made a new one, for example after Peaceful, and it knows nothing of our mobs yet
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=mannequin,tag=mobs.mob] if score @s phantom.id = #new mobs.id run tag @s add mobs.carried
execute if entity @e[type=mannequin,tag=mobs.carried] run function mobs:new_driver
tag @e[type=mannequin,tag=mobs.carried] remove mobs.carried

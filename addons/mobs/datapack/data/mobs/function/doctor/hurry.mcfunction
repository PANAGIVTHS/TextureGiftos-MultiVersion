# As what carries it, on the ground
execute store result score #x mobs.x run data get entity @s Motion[0] 10000
execute store result score #z mobs.x run data get entity @s Motion[2] 10000
execute store result entity @s Motion[0] double 0.00013 run scoreboard players get #x mobs.x
execute store result entity @s Motion[2] double 0.00013 run scoreboard players get #z mobs.x

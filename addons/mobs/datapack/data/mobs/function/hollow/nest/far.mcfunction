# #home: how far from home is it, squared
execute store result score #home mobs.x run data get entity @s Pos[0]
execute store result score #home mobs.z run data get entity @s Pos[2]
scoreboard players operation #home mobs.x -= @s mobs.home_x
scoreboard players operation #home mobs.z -= @s mobs.home_z
scoreboard players operation #home mobs.x *= #home mobs.x
scoreboard players operation #home mobs.z *= #home mobs.z
scoreboard players operation #home mobs.x += #home mobs.z

# As a mob, every 4 ticks: how fast is it? In hundredths of a block
execute store result score #x mobs.x run data get entity @s Pos[0] 100
execute store result score #z mobs.z run data get entity @s Pos[2] 100
scoreboard players operation @s mobs.x -= #x mobs.x
scoreboard players operation @s mobs.z -= #z mobs.z
scoreboard players operation @s mobs.x *= @s mobs.x
scoreboard players operation @s mobs.z *= @s mobs.z
scoreboard players operation @s mobs.x += @s mobs.z
scoreboard players set @s mobs.gait 0
execute if score @s mobs.x matches 150.. run scoreboard players set @s mobs.gait 1
execute if score @s mobs.x matches 2500.. run scoreboard players set @s mobs.gait 2
scoreboard players operation @s mobs.x = #x mobs.x
scoreboard players operation @s mobs.z = #z mobs.z

# The hole goes one block to where it heard them. The ground below has to be there
execute store result score #x mobs.x run data get entity @n[type=marker,tag=mobs.heard] Pos[0]
execute store result score #x0 mobs.x run data get entity @n[type=marker,tag=mobs.hole] Pos[0]
execute store result score #z mobs.x run data get entity @n[type=marker,tag=mobs.heard] Pos[2]
execute store result score #z0 mobs.x run data get entity @n[type=marker,tag=mobs.hole] Pos[2]
scoreboard players operation #x mobs.x -= #x0 mobs.x
scoreboard players operation #z mobs.x -= #z0 mobs.x
execute if score #x mobs.x matches 1.. run return run tp @n[type=marker,tag=mobs.hole] ~1 ~ ~
execute if score #x mobs.x matches ..-1 run return run tp @n[type=marker,tag=mobs.hole] ~-1 ~ ~
execute if score #z mobs.x matches 1.. run return run tp @n[type=marker,tag=mobs.hole] ~ ~ ~1
execute if score #z mobs.x matches ..-1 run return run tp @n[type=marker,tag=mobs.hole] ~ ~ ~-1

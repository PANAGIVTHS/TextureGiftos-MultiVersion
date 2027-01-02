# How far below their feet is it now? Nobody there any more: then it climbs up, and looks for them from there
scoreboard players set #top mobs.x 0
execute at @n[type=marker,tag=mobs.hole] rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^ ^1 positioned ~-1.5 ~1 ~-1.5 as @a[gamemode=!creative,gamemode=!spectator,dx=2,dy=40,dz=2,limit=1,sort=nearest] store result score #top mobs.x run data get entity @s Pos[1]
execute if score #top mobs.x matches 0 run return run tag @s remove mobs.to_top
execute store result score #mine mobs.x run data get entity @n[type=marker,tag=mobs.hole] Pos[1]
scoreboard players operation #top mobs.x -= #mine mobs.x
scoreboard players operation @s mobs.left = #top mobs.x

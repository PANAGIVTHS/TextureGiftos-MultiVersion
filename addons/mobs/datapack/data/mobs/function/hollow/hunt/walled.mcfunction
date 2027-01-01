# As it: is there a wall between it and who it hunts? Glass counts as one
tag @s remove mobs.walled
scoreboard players set #ray mobs.x 60
scoreboard players set #free mobs.x 0
execute positioned ~ ~1.3 ~ as @p[gamemode=!creative,gamemode=!spectator,distance=..12] facing entity @s eyes run function mobs:hollow/hunt/wall_ray
execute if score #free mobs.x matches 0 run tag @s add mobs.walled

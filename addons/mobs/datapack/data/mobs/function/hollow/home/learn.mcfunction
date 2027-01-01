# As it: do they live here? A roof, and a bed or a chest nearby
tag @s remove mobs.learned
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..64] at @s if function mobs:hollow/roof store success score #home mobs.x run function mobs:hollow/home/bed
execute if score #home mobs.x matches 1 run tag @s add mobs.learned
scoreboard players set #home mobs.x 0

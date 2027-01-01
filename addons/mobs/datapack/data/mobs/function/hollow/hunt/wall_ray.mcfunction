# From it to the eyes of a player
scoreboard players remove #ray mobs.x 1
execute if score #ray mobs.x matches ..0 run return 0
execute positioned ~ ~-1.55 ~ if entity @s[distance=..0.9] run return run scoreboard players set #free mobs.x 1
execute unless block ~ ~ ~ #mobs:open unless block ~ ~ ~ #minecraft:wooden_doors[open=true] run return 0
execute positioned ^ ^ ^0.4 run function mobs:hollow/hunt/wall_ray

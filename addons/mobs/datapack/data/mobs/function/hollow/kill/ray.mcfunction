# From the body to the eyes of a player. Leaves do not hide it
scoreboard players remove #ray mobs.x 1
execute if score #ray mobs.x matches ..0 run return 0
execute positioned ~ ~-1.55 ~ if entity @s[distance=..0.9] run return run scoreboard players set #free mobs.x 1
execute unless block ~ ~ ~ #phantom:see_through unless block ~ ~ ~ #minecraft:leaves run return 0
execute positioned ^ ^ ^0.6 run function mobs:hollow/kill/ray

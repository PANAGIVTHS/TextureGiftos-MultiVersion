# Like the other ray, but a few leaves in between are fine: it likes that
scoreboard players remove #ray mobs.x 1
execute if score #ray mobs.x matches ..0 run return 0
execute positioned ~ ~-1.55 ~ if entity @s[distance=..1.1] run return run scoreboard players set #free mobs.x 1
execute if block ~ ~ ~ #minecraft:leaves run scoreboard players add #leaves mobs.x 1
execute if score #leaves mobs.x matches 4.. run return 0
execute unless block ~ ~ ~ #minecraft:leaves unless block ~ ~ ~ #phantom:see_through run return 0
execute positioned ^ ^ ^0.6 run function mobs:hollow/tree/ray

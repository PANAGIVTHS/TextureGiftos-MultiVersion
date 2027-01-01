# From it to the eyes of a player
scoreboard players remove #ray mobs.x 1
execute if score #ray mobs.x matches ..0 run return 0
execute positioned ~ ~-1.55 ~ if entity @s[distance=..0.9] run return run scoreboard players set #eye mobs.x 1
execute unless block ~ ~ ~ #phantom:see_through run return 0
execute positioned ^ ^ ^0.6 run function mobs:skinwalker/ray

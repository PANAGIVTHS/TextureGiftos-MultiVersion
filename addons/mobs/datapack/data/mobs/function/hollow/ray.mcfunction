scoreboard players remove #ray mobs.x 1
execute if score #ray mobs.x matches ..0 run return 0
execute positioned ~ ~-1.8 ~ if entity @e[type=mannequin,tag=mobs.looked_at,distance=..1.9] run return run tag @e[type=mannequin,tag=mobs.looked_at,limit=1] add mobs.watched
execute unless block ~ ~ ~ #phantom:see_through run return 0
execute positioned ^ ^ ^0.6 run function mobs:hollow/ray

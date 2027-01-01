# Behind it, from where they stand
execute unless block ~ ~ ~ #mobs:open run return 0
scoreboard players set #fall mobs.x 0
execute positioned ~ ~1 ~ run function mobs:hollow/floor {most:4}
tag @e[type=marker,tag=mobs.spot] add mobs.trunk

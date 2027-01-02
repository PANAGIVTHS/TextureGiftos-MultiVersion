execute unless block ~ ~-1 ~ #mobs:open run return run function mobs:hollow/hide/good
scoreboard players add #fall mobs.x 1
execute if score #fall mobs.x matches 7.. run return 0
execute positioned ~ ~-1 ~ run function mobs:hollow/hide/surface

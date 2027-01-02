execute if block ~ ~ ~ #mobs:open unless block ~ ~-1 ~ #mobs:open align y run return run summon marker ~ ~ ~ {Tags:["mobs.foot"]}
scoreboard players add #fall mobs.x 1
execute if score #fall mobs.x matches 8.. run return 0
execute positioned ~ ~-1 ~ run function mobs:hollow/corner/floor

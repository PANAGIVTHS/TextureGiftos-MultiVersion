scoreboard players add #high mobs.x 1
execute if score #high mobs.x matches 24.. run return run scoreboard players set #high mobs.x -1
execute unless block ~ ~1 ~ #mobs:open run return run scoreboard players set #high mobs.x -1
execute positioned ~ ~1 ~ if block ^ ^ ^1 #mobs:open if block ^ ^1 ^1 #mobs:open run return 1
execute positioned ~ ~1 ~ run function mobs:hollow/haul/measure_on

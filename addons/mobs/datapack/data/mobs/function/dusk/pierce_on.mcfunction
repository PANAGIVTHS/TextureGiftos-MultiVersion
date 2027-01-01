# 0.75 blocks further
scoreboard players remove #far mobs.x 1
particle minecraft:end_rod ~ ~ ~ 0.02 0.02 0.02 0.01 1 force
particle minecraft:dust{color:[0.75,0.3,1.0],scale:1.1} ~ ~ ~ 0.06 0.06 0.06 0 2 force
execute positioned ~ ~-0.9 ~ run tag @e[distance=..1.25,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] add mobs.struck
execute unless block ~ ~ ~ #mobs:open run return 0
execute if score #far mobs.x matches 1.. positioned ^ ^ ^0.75 run function mobs:dusk/pierce_on

# At his feet, in one of the four directions
execute unless block ^ ^ ^1 #mobs:grave_air run return 0
execute unless block ^ ^-1 ^1 #mobs:soil run return 0
execute unless block ^ ^-2 ^1 #mobs:below_grave run return 0
execute unless block ^ ^ ^2 #mobs:grave_air run return 0
execute unless block ^ ^-1 ^2 #mobs:soil run return 0
execute unless block ^ ^-2 ^2 #mobs:below_grave run return 0
execute unless block ^ ^ ^3 #mobs:grave_air run return 0
execute unless block ^ ^-1 ^3 #mobs:soil run return 0
execute unless block ^ ^-2 ^3 #mobs:below_grave run return 0
scoreboard players set #ok mobs.x 1
execute positioned ^ ^ ^1 run summon marker ~ ~ ~ {Tags:["mobs.tomb","mobs.tomb_new"]}
execute positioned ^ ^ ^1 as @n[type=marker,tag=mobs.tomb_new,distance=..0.5] run rotate @s ~ 0
tag @s add mobs.digging

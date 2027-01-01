scoreboard players remove #ray mobs.x 1
execute if score #ray mobs.x matches ..0 run return 0
execute if block ~ ~ ~ #minecraft:logs align xyz positioned ~0.5 ~ ~0.5 positioned ^ ^ ^1.45 run return run function mobs:hollow/tree/behind
execute unless block ~ ~ ~ #phantom:see_through run return 0
execute positioned ^ ^ ^0.8 run function mobs:hollow/tree/on

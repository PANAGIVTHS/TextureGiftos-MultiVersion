# At the ground, turned away from them
scoreboard players remove #ray mobs.x 1
execute if score #ray mobs.x matches ..0 run return 0
execute if score #ray mobs.x matches ..19 if block ~ ~1 ~ #minecraft:logs run return run function mobs:hollow/tree/trunk
# One step: straight on, up, or down
execute positioned ^ ^ ^0.9 if block ~ ~1 ~ #minecraft:logs run return run function mobs:hollow/tree/on
execute positioned ^ ^ ^0.9 if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run return run function mobs:hollow/tree/on
execute positioned ^ ^1 ^0.9 if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run return run function mobs:hollow/tree/on
execute positioned ^ ^-1 ^0.9 if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run return run function mobs:hollow/tree/on
execute positioned ^ ^-2 ^0.9 if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run function mobs:hollow/tree/on

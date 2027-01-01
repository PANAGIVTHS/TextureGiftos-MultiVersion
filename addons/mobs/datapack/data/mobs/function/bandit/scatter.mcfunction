# Iron thorns, for whoever runs after him
swing @s offhand
execute store result score #thorns mobs.x if entity @e[type=marker,tag=mobs.zone_caltrops,distance=..16]
execute if score #thorns mobs.x matches 8.. run return 0
execute rotated ~ 0 positioned ^0 ^ ^1.2 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"caltrops",life:300}
execute rotated ~ 0 positioned ^1.4 ^ ^1.8 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"caltrops",life:300}
execute rotated ~ 0 positioned ^-1.4 ^ ^1.8 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"caltrops",life:300}

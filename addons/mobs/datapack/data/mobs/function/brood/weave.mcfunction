# Nets everywhere around her
playsound minecraft:block.cobweb.place hostile @a ~ ~ ~ 1.5 0.6
execute rotated 20 0 positioned ^ ^ ^3.5 if block ~ ~ ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"net",life:400}
execute rotated 85 0 positioned ^ ^ ^5 if block ~ ~ ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"net",life:400}
execute rotated 150 0 positioned ^ ^ ^4 if block ~ ~ ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"net",life:400}
execute rotated 215 0 positioned ^ ^ ^5.5 if block ~ ~ ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"net",life:400}
execute rotated 280 0 positioned ^ ^ ^3.8 if block ~ ~ ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"net",life:400}
execute rotated 330 0 positioned ^ ^ ^5.2 if block ~ ~ ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"net",life:400}

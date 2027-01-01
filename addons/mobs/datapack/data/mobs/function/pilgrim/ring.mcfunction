# A ring of fire around them
swing @s mainhand
playsound minecraft:item.firecharge.use hostile @a ~ ~ ~ 1.2 0.5
execute rotated 0 0 positioned ^ ^ ^2.6 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"fire",life:90}
execute rotated 45 0 positioned ^ ^ ^2.6 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"fire",life:90}
execute rotated 90 0 positioned ^ ^ ^2.6 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"fire",life:90}
execute rotated 135 0 positioned ^ ^ ^2.6 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"fire",life:90}
execute rotated 180 0 positioned ^ ^ ^2.6 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"fire",life:90}
execute rotated 225 0 positioned ^ ^ ^2.6 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"fire",life:90}
execute rotated 270 0 positioned ^ ^ ^2.6 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"fire",life:90}
execute rotated 315 0 positioned ^ ^ ^2.6 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"fire",life:90}

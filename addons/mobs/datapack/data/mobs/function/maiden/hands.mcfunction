# Those who wept before her
playsound minecraft:entity.ghast.scream hostile @a ~ ~ ~ 1.2 0.6
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..20] run function mobs:zones/start {kind:"hands",life:34}
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..20] rotated 20 0 positioned ^ ^ ^2 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"hands",life:40}
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..20] rotated 140 0 positioned ^ ^ ^2 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"hands",life:40}
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..20] rotated 260 0 positioned ^ ^ ^2 unless block ~ ~-0.5 ~ #mobs:open run function mobs:zones/start {kind:"hands",life:40}

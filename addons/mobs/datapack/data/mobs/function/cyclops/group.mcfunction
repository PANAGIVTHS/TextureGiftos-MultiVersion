# It has its sheep with it
function mobs:cyclops/summon
execute positioned ~3 ~ ~2 if block ~ ~ ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run summon sheep ~ ~ ~
execute positioned ~-3 ~ ~1 if block ~ ~ ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run summon sheep ~ ~ ~
execute positioned ~1 ~ ~4 if block ~ ~ ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run summon sheep ~ ~ ~

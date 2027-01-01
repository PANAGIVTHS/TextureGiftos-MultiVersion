# Three of them, with one candle each
function mobs:kobold/summon
execute positioned ~1.5 ~ ~0.7 if block ~ ~1 ~ #mobs:open run function mobs:kobold/summon
execute positioned ~-1.2 ~ ~1.3 if block ~ ~1 ~ #mobs:open run function mobs:kobold/summon

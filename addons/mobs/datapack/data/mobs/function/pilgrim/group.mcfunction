# Three of them on their way, one behind the other
function mobs:pilgrim/summon
tag @n[type=mannequin,tag=mobs.pilgrim,distance=..1] add mobs.leads
execute positioned ~1.4 ~ ~0.5 run function mobs:pilgrim/summon
execute positioned ~2.6 ~ ~1.2 run function mobs:pilgrim/summon

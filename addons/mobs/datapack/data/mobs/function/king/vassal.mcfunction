particle minecraft:large_smoke ~ ~0.5 ~ 0.4 0.8 0.4 0.03 50
particle minecraft:flame ~ ~0.5 ~ 0.4 0.8 0.4 0.03 20
function mobs:knight/summon
tag @e[type=mannequin,tag=mobs.knight,distance=..1.5] add mobs.vassal

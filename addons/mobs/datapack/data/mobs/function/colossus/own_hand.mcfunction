particle minecraft:poof ~ ~0.3 ~ 0.3 0.2 0.3 0.03 12
function mobs:hand/summon
execute as @n[type=mannequin,tag=mobs.hand,distance=..1.5] run function mobs:colossus/freed

# Up. From here on it can walk
execute at @s if entity @e[type=marker,tag=mobs.shaft,distance=..5] as @n[type=mannequin,tag=mobs.hollow,distance=..1] run scoreboard players set @s mobs.squeezed 15
function mobs:hollow/haul/over

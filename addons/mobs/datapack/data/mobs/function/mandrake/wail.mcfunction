# It wakes everything that is planted around here
tag @s add mobs.locked
playsound minecraft:entity.ghast.scream hostile @a ~ ~ ~ 1.4 1.9
playsound minecraft:entity.goat.screaming.ambient hostile @a ~ ~ ~ 1.4 1.8
tag @e[type=mannequin,tag=mobs.planted,distance=..16] add mobs.called
function mobs:mandrake/wail_on

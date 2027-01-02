# A ghoul climbs out of the ground here, at once
function mobs:ghoul/summon
execute as @n[type=mannequin,tag=mobs.buried,distance=..1.5] run tag @s add mobs.called
execute if entity @e[type=mannequin,tag=mobs.at_site,distance=..12] run tag @e[type=mannequin,tag=mobs.ghoul,distance=..1.5] add mobs.natural
tag @e[type=mannequin,tag=mobs.ghoul,distance=..1.5] add mobs.raised

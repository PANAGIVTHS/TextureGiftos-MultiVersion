# Nobody is there. The body stays where it is
tag @s remove mobs.drags
function mobs:hollow/thaw
tag @s remove mobs.busy
tag @e[type=mannequin,tag=mobs.corpse,distance=..12] add mobs.left

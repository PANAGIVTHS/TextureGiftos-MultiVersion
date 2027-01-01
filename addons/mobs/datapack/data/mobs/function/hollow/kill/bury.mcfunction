# Here. The ground takes them
tag @s remove mobs.drags
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.9 run tp @n[type=mannequin,tag=mobs.corpse,distance=..24] ~ ~ ~ ~90 0
tag @n[type=mannequin,tag=mobs.corpse,distance=..24] add mobs.sinks
function mobs:hollow/anim/bury/play
tag @s add mobs.locked

# Something came in between: the pit is closed again
execute if entity @s[tag=mobs.digging] as @n[type=marker,tag=mobs.tomb_new,distance=..24] at @s run function mobs:digger/close
tag @s remove mobs.digging

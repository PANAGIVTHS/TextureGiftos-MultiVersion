# The first block of the pit
execute as @n[type=marker,tag=mobs.tomb_new,distance=..4] at @s run setblock ~ ~-1 ~ air destroy
execute as @n[type=marker,tag=mobs.tomb_new,distance=..4] at @s run kill @e[type=item,distance=..1.5]

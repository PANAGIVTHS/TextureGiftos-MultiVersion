# Someone goes in
execute as @n[type=marker,tag=mobs.tomb_new,distance=..4] at @s run function mobs:digger/put_in
playsound minecraft:block.wood.place hostile @a ~ ~ ~ 1 0.6

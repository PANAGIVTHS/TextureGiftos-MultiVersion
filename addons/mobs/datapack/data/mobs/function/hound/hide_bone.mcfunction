# The bone is in the ground now. Whoever was near when it lay there is no enemy any more
execute as @n[type=item,distance=..4] if items entity @s contents #mobs:bones run function mobs:more/eaten
particle minecraft:heart ~ ~1.3 ~ 0.3 0.2 0.3 0 4
playsound minecraft:entity.wolf.ambient hostile @a ~ ~ ~ 0.9 0.9

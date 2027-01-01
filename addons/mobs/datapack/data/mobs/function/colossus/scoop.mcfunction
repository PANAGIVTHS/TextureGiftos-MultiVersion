playsound minecraft:entity.skeleton.step hostile @a ~ ~ ~ 1.4 0.6
execute as @n[type=item,distance=..7] if items entity @s contents #mobs:bones run kill @s
execute as @n[type=skeleton,distance=..7] run damage @s 100 minecraft:generic

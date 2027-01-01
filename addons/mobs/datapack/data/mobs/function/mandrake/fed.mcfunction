# Bone meal: it likes you now, and gives you one of its roots
execute as @n[type=item,distance=..3.5] if items entity @s contents bone_meal run function mobs:more/eaten
playsound minecraft:item.bone_meal.use hostile @a ~ ~ ~ 1 1
particle minecraft:happy_villager ~ ~0.8 ~ 0.4 0.4 0.4 0 20
execute rotated ~ 0 run loot spawn ^ ^0.6 ^0.5 loot mobs:mandrake_gift

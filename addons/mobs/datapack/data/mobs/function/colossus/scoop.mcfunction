playsound minecraft:entity.skeleton.step hostile @a ~ ~ ~ 1.4 0.6
tag @s remove mobs.full
execute as @e[type=item,distance=..7] if items entity @s contents #mobs:bones run tag @s add mobs.wanted
execute if entity @e[type=item,tag=mobs.wanted,distance=..7] run tag @s add mobs.full
execute if entity @e[type=skeleton,distance=..7] run tag @s add mobs.full
kill @n[type=item,tag=mobs.wanted,distance=..7]
tag @e[type=item,tag=mobs.wanted,distance=..8] remove mobs.wanted
execute as @n[type=skeleton,distance=..7] run damage @s 100 minecraft:generic

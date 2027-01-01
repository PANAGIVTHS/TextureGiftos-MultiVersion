# Your cat and your dog know where it is
execute as @e[type=cat,distance=..18,limit=2] at @s run playsound minecraft:entity.cat.hiss neutral @a[distance=..20] ~ ~ ~ 1 0.9
execute as @e[type=wolf,distance=..18,limit=2] at @s run playsound minecraft:entity.wolf.growl neutral @a[distance=..20] ~ ~ ~ 1 0.9
execute as @e[type=#mobs:pets,distance=..18,limit=4] at @s facing entity @n[type=mannequin,tag=mobs.hollow] eyes run rotate @s ~ ~

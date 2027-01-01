execute at @n[type=marker,tag=mobs.door,distance=..8] run playsound minecraft:entity.zombie.attack_wooden_door hostile @a ~ ~ ~ 2 0.5
execute at @n[type=marker,tag=mobs.door,distance=..8] if block ~ ~ ~ #mobs:window run playsound minecraft:block.glass.hit hostile @a ~ ~ ~ 2 0.5
execute at @n[type=marker,tag=mobs.door,distance=..8] run particle minecraft:crit ~ ~0.8 ~ 0.3 0.5 0.3 0.1 16
execute as @a[distance=..12] at @s run rotate @s ~0.8 ~-1.2

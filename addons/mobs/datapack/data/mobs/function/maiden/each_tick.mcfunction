execute if entity @s[tag=mobs.image] run function mobs:maiden/image_tick
execute if score #beat20 mobs.time matches 0 run particle minecraft:white_ash ~ ~1 ~ 0.8 0.8 0.8 0 6
execute if entity @s[tag=mobs.weeping] if score #beat20 mobs.time matches 0 run particle minecraft:falling_water ~ ~0.9 ~ 0.15 0.05 0.15 0 3

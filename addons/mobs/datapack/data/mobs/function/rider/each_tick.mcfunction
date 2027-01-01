execute store result bossbar mobs:rider value run data get entity @s Health
execute if score #beat4 mobs.time matches 0 run bossbar set mobs:rider players @a[distance=..48]
execute if entity @s[tag=mobs.charging] run function mobs:rider/charging
execute if entity @s[tag=mobs.broken] if score #beat4 mobs.time matches 0 run particle minecraft:soul_fire_flame ~ ~1 ~ 0.6 0.8 0.6 0.02 5

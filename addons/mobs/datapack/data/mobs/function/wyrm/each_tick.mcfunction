execute store result bossbar mobs:wyrm value run data get entity @s Health
execute if score #beat4 mobs.time matches 0 run bossbar set mobs:wyrm players @a[distance=..48]
execute if entity @s[tag=mobs.sunken] if score #beat4 mobs.time matches 0 run particle minecraft:ash ~ ~0.6 ~ 1 0.3 1 0.02 8

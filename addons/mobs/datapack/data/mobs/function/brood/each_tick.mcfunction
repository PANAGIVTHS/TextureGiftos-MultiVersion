execute store result bossbar mobs:brood value run data get entity @s Health
execute if score #beat4 mobs.time matches 0 run bossbar set mobs:brood players @a[distance=..48]
execute if entity @s[tag=mobs.broken] if score #beat4 mobs.time matches 0 run particle minecraft:dust{color:[0.45,0.9,0.15],scale:1.5} ~ ~1 ~ 1 0.5 1 0 4

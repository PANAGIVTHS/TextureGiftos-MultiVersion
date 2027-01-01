execute store result bossbar mobs:countess value run data get entity @s Health
execute if score #beat4 mobs.time matches 0 run bossbar set mobs:countess players @a[distance=..48]
execute if entity @s[tag=mobs.broken] if score #beat4 mobs.time matches 0 run particle minecraft:dust{color:[0.7,0.03,0.08],scale:1.6} ~ ~1.4 ~ 0.8 0.5 0.8 0 4
execute if score #beat20 mobs.time matches 0 run function mobs:countess/sun

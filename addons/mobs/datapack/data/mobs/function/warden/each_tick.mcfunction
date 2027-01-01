execute store result bossbar mobs:warden value run data get entity @s Health
execute if score #beat4 mobs.time matches 0 run bossbar set mobs:warden players @a[distance=..48]
execute if entity @s[tag=mobs.sunken] if score #beat4 mobs.time matches 0 run function mobs:warden/under

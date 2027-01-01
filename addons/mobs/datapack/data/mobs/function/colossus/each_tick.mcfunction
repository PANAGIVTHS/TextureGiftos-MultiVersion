execute store result bossbar mobs:colossus value run data get entity @s Health
execute unless entity @s[tag=mobs.posted] if score #beat4 mobs.time matches 0 run bossbar set mobs:colossus players @a[distance=..48]
execute if entity @s[tag=mobs.posted] run function mobs:colossus/still

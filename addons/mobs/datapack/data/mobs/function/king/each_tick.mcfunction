execute store result bossbar mobs:king value run data get entity @s Health
bossbar set mobs:king players @a[distance=..48]
execute if entity @s[tag=mobs.broken] on passengers if entity @s[tag=mobs.lead] run particle minecraft:flame ~ ~-1.6 ~ 0.5 1 0.5 0.01 2
execute if entity @s[tag=mobs.broken] if score #beat4 mobs.time matches 0 run particle minecraft:large_smoke ~ ~2.5 ~ 0.5 0.6 0.5 0.01 2
execute if score @s mobs.rest matches 1.. run scoreboard players remove @s mobs.rest 1
execute if entity @s[tag=mobs.stunned] run function mobs:parry/tick
execute if score #beat4 mobs.time matches 0 run function mobs:king/turns

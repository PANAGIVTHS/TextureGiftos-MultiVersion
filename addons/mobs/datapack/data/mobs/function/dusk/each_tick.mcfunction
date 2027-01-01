execute store result bossbar mobs:dusk value run data get entity @s Health
bossbar set mobs:dusk players @a[distance=..64]
execute if score @s mobs.rest matches 1.. run scoreboard players remove @s mobs.rest 1
execute if score #beat4 mobs.time matches 0 run particle minecraft:dust{color:[0.55,0.25,0.95],scale:1.0} ~ ~1.8 ~ 0.4 0.8 0.4 0 2
execute if entity @s[tag=mobs.broken] run particle minecraft:witch ~ ~2 ~ 0.5 0.9 0.5 0 2
execute if entity @s[tag=mobs.charging] run function mobs:dusk/charging
execute if score #beat4 mobs.time matches 0 as @p[gamemode=!creative,gamemode=!spectator,distance=..64] run function mobs:dusk/watch

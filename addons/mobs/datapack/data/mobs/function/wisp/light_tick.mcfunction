# As a false light, at it: drifts around, and goes out when somebody comes close
scoreboard players remove @s mobs.time 1
rotate @s ~3 0
execute rotated as @s run tp @s ^ ^ ^0.12
execute if score #beat4 mobs.time matches 0 run particle minecraft:soul_fire_flame ~ ~ ~ 0.1 0.15 0.1 0.01 2
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..1.6] run scoreboard players set @s mobs.time 0
execute if score @s mobs.time matches ..0 run particle minecraft:soul ~ ~ ~ 0.1 0.1 0.1 0.05 12
execute if score @s mobs.time matches ..0 run playsound minecraft:block.glass.break hostile @a ~ ~ ~ 0.7 1.6
execute if score @s mobs.time matches ..0 run kill @s

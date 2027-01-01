# They stay as long as it is around
execute if score #beat4 mobs.time matches 0 run particle minecraft:soul_fire_flame ~ ~2 ~ 0.4 0.3 0.4 0.01 1
execute if score #beat20 mobs.time matches 0 as @e[type=skeleton,tag=mobs.minion,distance=..40] run scoreboard players set @s mobs.time 40

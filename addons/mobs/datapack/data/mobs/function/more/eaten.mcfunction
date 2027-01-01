execute at @s run particle minecraft:item{item:"minecraft:rotten_flesh"} ~ ~0.2 ~ 0.15 0.1 0.15 0.05 12
execute store result score #count mobs.x run data get entity @s Item.count
execute if score #count mobs.x matches ..1 run return run kill @s
execute store result entity @s Item.count int 1 run scoreboard players remove #count mobs.x 1

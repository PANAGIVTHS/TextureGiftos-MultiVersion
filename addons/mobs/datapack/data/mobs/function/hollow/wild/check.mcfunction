# As the place, at it
execute if entity @a[distance=..40] run return 0
scoreboard players set #woods mobs.x 0
execute if biome ~ ~ ~ #minecraft:is_forest run scoreboard players set #woods mobs.x 1
execute if biome ~ ~ ~ #minecraft:is_taiga run scoreboard players set #woods mobs.x 1
execute if biome ~ ~ ~ pale_garden run scoreboard players set #woods mobs.x 1
execute unless score #woods mobs.x matches 1 run return 0
execute unless block ~ ~ ~ #mobs:open run return 0
execute unless block ~ ~1 ~ #mobs:open run return 0
execute unless block ~ ~2 ~ #mobs:open run return 0
execute unless block ~ ~3 ~ #mobs:open run return 0
execute if block ~ ~-1 ~ #minecraft:leaves run return 0
execute if block ~ ~-1 ~ #minecraft:logs run return 0
execute if block ~ ~ ~ water run return 0
execute if block ~ ~ ~ lava run return 0
execute if block ~ ~-1 ~ #mobs:open run return 0
execute if entity @e[type=marker,tag=mobs.site,distance=..40] run return 0
execute store success score #good mobs.x run function mobs:hollow/wild/trunk

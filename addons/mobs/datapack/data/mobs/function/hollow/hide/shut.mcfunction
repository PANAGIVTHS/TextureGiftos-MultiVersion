# A ceiling, or a hole that is so narrow that it is as good as one
execute unless block ~ ~2 ~ #mobs:open run return run scoreboard players set #shut mobs.x 1
execute unless block ~ ~3 ~ #mobs:open run return run scoreboard players set #shut mobs.x 1
execute unless block ~ ~4 ~ #mobs:open run return run scoreboard players set #shut mobs.x 1
execute unless block ~ ~5 ~ #mobs:open run return run scoreboard players set #shut mobs.x 1
execute unless block ~ ~6 ~ #mobs:open run return run scoreboard players set #shut mobs.x 1
scoreboard players set #sides mobs.x 0
execute unless block ~1 ~1 ~ #mobs:open run scoreboard players add #sides mobs.x 1
execute unless block ~-1 ~1 ~ #mobs:open run scoreboard players add #sides mobs.x 1
execute unless block ~ ~1 ~1 #mobs:open run scoreboard players add #sides mobs.x 1
execute unless block ~ ~1 ~-1 #mobs:open run scoreboard players add #sides mobs.x 1
execute if score #sides mobs.x matches 3.. run scoreboard players set #shut mobs.x 1

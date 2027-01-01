scoreboard players remove #near mobs.spawns 2
execute if score #near mobs.spawns matches ..1 run scoreboard players set #near mobs.spawns 2
tellraw @a [{"text":"[Mobs] At most around each player: ","color":"yellow"},{"score":{"name":"#near","objective":"mobs.spawns"}}]

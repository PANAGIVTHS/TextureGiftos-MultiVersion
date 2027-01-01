# More of them: up to 16 around a player
scoreboard players add #near mobs.spawns 2
execute if score #near mobs.spawns matches 17.. run scoreboard players set #near mobs.spawns 16
tellraw @a [{"text":"[Mobs] At most around each player: ","color":"green"},{"score":{"name":"#near","objective":"mobs.spawns"}}]

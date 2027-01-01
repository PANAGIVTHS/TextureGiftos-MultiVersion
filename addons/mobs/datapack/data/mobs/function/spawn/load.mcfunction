# How many of those that appeared by themselves may be around one player, and how many in all worlds
scoreboard objectives add mobs.spawns dummy
execute unless score #on mobs.spawns matches 0..1 run scoreboard players set #on mobs.spawns 1
execute unless score #near mobs.spawns matches 0.. run scoreboard players set #near mobs.spawns 8
execute unless score #all mobs.spawns matches 0.. run scoreboard players set #all mobs.spawns 30
execute unless score #pause mobs.spawns matches 1.. run scoreboard players set #pause mobs.spawns 10
function mobs:spawn/defaults

# How many of those that appeared by themselves may be around one player, and how many in all worlds
scoreboard objectives add mobs.spawns dummy
execute unless score #on mobs.spawns matches 0..1 run scoreboard players set #on mobs.spawns 1
execute unless score #near mobs.spawns matches 0.. run scoreboard players set #near mobs.spawns 7
execute unless score #all mobs.spawns matches 0.. run scoreboard players set #all mobs.spawns 30
execute unless score #pause mobs.spawns matches 1.. run scoreboard players set #pause mobs.spawns 12
# Worlds from before the rates changed get the new ones once
execute unless score #rates mobs.spawns matches 2.. run scoreboard players set #near mobs.spawns 7
execute unless score #rates mobs.spawns matches 2.. run scoreboard players set #pause mobs.spawns 12
scoreboard players set #rates mobs.spawns 2
function mobs:spawn/defaults

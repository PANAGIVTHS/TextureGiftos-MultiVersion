# Once a second: every #pause seconds something may appear around each player
scoreboard players add #waited mobs.spawns 1
execute if score #waited mobs.spawns < #pause mobs.spawns run return 0
scoreboard players set #waited mobs.spawns 0
execute unless score #on mobs.spawns matches 1 run return 0
execute store result score #level mobs.x run difficulty
execute if score #level mobs.x matches 0 run return 0
execute as @a[gamemode=!spectator] at @s run function mobs:spawn/try
execute if score #hollow mobs.spawns matches 1 as @a[gamemode=!spectator] at @s if dimension minecraft:overworld run function mobs:hollow/wild/try

# As the middle of an arena or a camp, at it: somebody comes near, and whoever lives here appears
execute unless score #on mobs.spawns matches 1 run return 0
execute store result score #level mobs.x run difficulty
execute if score #level mobs.x matches 0 run return 0
tag @e[type=mannequin,tag=mobs.mob,distance=..48] add mobs.before
execute store result score #pack mobs.x run random value 0..1
execute as @e[type=marker,tag=mobs.stand,distance=..40] at @s run function mobs:site/who
scoreboard players operation #site mobs.x = @s mobs.site
scoreboard players set #came mobs.x 0
execute as @e[type=mannequin,tag=mobs.mob,tag=!mobs.before,distance=..48] run function mobs:site/lives_here
tag @e[type=mannequin,tag=mobs.before] remove mobs.before
scoreboard players set @s mobs.wait 0
execute if score #came mobs.x matches 1.. run scoreboard players set @s mobs.state 1

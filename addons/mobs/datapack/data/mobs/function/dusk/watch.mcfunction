# As whom he shoots at, every 4 ticks: how far they went since the last time
scoreboard players operation #step_x mobs.x = #was_x mobs.x
scoreboard players operation #step_z mobs.x = #was_z mobs.x
execute store result score #was_x mobs.x run data get entity @s Pos[0] 1000
execute store result score #was_z mobs.x run data get entity @s Pos[2] 1000
scoreboard players operation #step_x mobs.x -= #was_x mobs.x
scoreboard players operation #step_z mobs.x -= #was_z mobs.x
scoreboard players operation #step_x mobs.x *= #-1 mobs.x
scoreboard players operation #step_z mobs.x *= #-1 mobs.x
# A teleport is not a step
execute unless score #step_x mobs.x matches -2500..2500 run scoreboard players set #step_x mobs.x 0
execute unless score #step_z mobs.x matches -2500..2500 run scoreboard players set #step_z mobs.x 0

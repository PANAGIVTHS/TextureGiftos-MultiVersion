function mobs:rider/anim/charge/play
tag @s add mobs.locked
tag @s add mobs.charging
scoreboard players set @s mobs.state 0
playsound minecraft:entity.skeleton_horse.death hostile @a ~ ~ ~ 1.6 0.8

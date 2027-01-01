function mobs:minotaur/anim/charge/play
tag @s add mobs.locked
tag @s add mobs.charging
tag @s remove mobs.crashed
scoreboard players set @s mobs.state 0
playsound minecraft:entity.ravager.roar hostile @a ~ ~ ~ 1.2 0.9

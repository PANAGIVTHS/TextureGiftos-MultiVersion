# As a bomb on the ground, at it
scoreboard players remove @s mobs.time 1
particle minecraft:smoke ~ ~0.5 ~ 0 0 0 0.02 1
particle minecraft:small_flame ~ ~0.4 ~ 0.05 0.05 0.05 0 1
execute if score #beat4 mobs.time matches 0 run playsound minecraft:block.fire.ambient hostile @a ~ ~ ~ 0.8 1.8
execute if score @s mobs.time matches ..0 run function mobs:kobold/boom

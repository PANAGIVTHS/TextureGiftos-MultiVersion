# Below half of its health its scales fall off, and what is below glows
tag @s add mobs.broken
attribute @s armor base set 2
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1.6 0.5
playsound minecraft:block.lava.extinguish hostile @a ~ ~ ~ 2 0.5
particle minecraft:lava ~ ~3 ~ 0.6 2 0.6 0 60
particle minecraft:block{block_state:"minecraft:basalt"} ~ ~3 ~ 0.6 2 0.6 0.1 150

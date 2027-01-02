# A hand on the edge, right at their feet
playsound minecraft:block.wood.hit hostile @a ~ ~4 ~ 2 0.5
playsound minecraft:block.bone_block.break hostile @a ~ ~4 ~ 1.6 0.5
execute rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^4.1 ^0.6 run particle minecraft:block{block_state:"minecraft:dirt"} ~ ~ ~ 0.3 0.05 0.2 0.05 8

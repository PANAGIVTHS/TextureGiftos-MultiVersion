playsound minecraft:block.wood.place hostile @a ~ ~ ~ 1.2 0.5
playsound minecraft:entity.creaking.sway hostile @a ~ ~ ~ 1.2 0.6
playsound minecraft:block.bone_block.break hostile @a ~ ~ ~ 0.8 0.6
execute rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^0.6 ^ run particle minecraft:block{block_state:"minecraft:pale_oak_wood"} ~ ~ ~ 0.4 0.4 0.3 0.05 14

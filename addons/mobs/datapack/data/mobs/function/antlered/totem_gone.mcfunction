playsound minecraft:block.wood.break hostile @a ~ ~ ~ 1.6 0.6
playsound minecraft:entity.skeleton.death hostile @a ~ ~ ~ 1 0.6
particle minecraft:block{block_state:"minecraft:oak_log"} ~ ~1 ~ 0.4 0.8 0.4 0.1 80
particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~2.2 ~ 0.4 0.4 0.4 0.1 30
particle minecraft:smoke ~ ~1.4 ~ 0.4 0.8 0.4 0.02 25
kill @e[type=interaction,tag=mobs.totem_touch,distance=..1]
kill @e[tag=mobs.totem,distance=..1]

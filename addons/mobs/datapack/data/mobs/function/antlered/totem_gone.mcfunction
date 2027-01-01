playsound minecraft:block.wood.break hostile @a ~ ~ ~ 1.6 0.6
particle minecraft:block{block_state:"minecraft:oak_log"} ~ ~1 ~ 0.3 0.7 0.3 0.1 60
kill @e[type=interaction,tag=mobs.totem_touch,distance=..1]
kill @e[type=block_display,tag=mobs.totem,distance=..1]

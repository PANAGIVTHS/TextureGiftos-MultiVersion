playsound minecraft:block.bubble_column.upwards_ambient hostile @a ~ ~ ~ 0.9 1
execute at @n[type=block_display,tag=mobs.cauldron,distance=..5] run particle minecraft:bubble_pop ~ ~1 ~ 0.2 0.05 0.2 0.02 6
execute at @n[type=block_display,tag=mobs.cauldron,distance=..5] run particle minecraft:dust{color:[0.45,0.9,0.3],scale:1.1} ~ ~1.05 ~ 0.25 0.1 0.25 0 6

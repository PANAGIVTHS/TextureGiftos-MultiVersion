# As what was hit
data remove entity @s attack
scoreboard players remove @n[type=block_display,tag=mobs.totem_main] mobs.state 1
playsound minecraft:block.wood.hit hostile @a ~ ~ ~ 1.5 0.6
particle minecraft:block{block_state:"minecraft:oak_log"} ~ ~1.2 ~ 0.3 0.5 0.3 0.1 20

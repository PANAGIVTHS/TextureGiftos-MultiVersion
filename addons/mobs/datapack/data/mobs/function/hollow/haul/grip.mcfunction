function mobs:hollow/climb/grip
playsound minecraft:block.stone.break hostile @a ~ ~ ~ 1 0.5
execute rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^3 ^0.5 run particle minecraft:block{block_state:"minecraft:dirt"} ~ ~ ~ 0.3 0.1 0.2 0.05 6

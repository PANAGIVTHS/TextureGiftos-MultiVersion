# Its hand goes through the glass, if there still is some
execute at @n[type=marker,tag=mobs.hole,distance=..3] unless block ~ ~ ~ #mobs:window run return run function mobs:hollow/climb/grip
execute at @n[type=marker,tag=mobs.hole,distance=..3] run setblock ~ ~ ~ air destroy
playsound minecraft:block.glass.break hostile @a ~ ~ ~ 2 0.7
playsound minecraft:entity.zombie.attack_iron_door hostile @a ~ ~ ~ 1 0.7
execute rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^0.6 ^0.7 run particle minecraft:block{block_state:"minecraft:glass"} ~ ~ ~ 0.3 0.3 0.3 0.1 40
execute as @a[distance=..8] at @s run rotate @s ~1.5 ~-2

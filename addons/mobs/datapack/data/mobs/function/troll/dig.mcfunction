playsound minecraft:block.stone.break hostile @a ~ ~ ~ 1.5 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 run particle minecraft:block{block_state:"minecraft:stone"} ^1 ^0.3 ^1.6 0.5 0.2 0.5 0.1 40

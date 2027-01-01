playsound minecraft:block.stone.hit hostile @a ~ ~ ~ 1 1.1
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^0.9 run particle minecraft:block{block_state:"minecraft:stone"} ~ ~0.7 ~ 0.15 0.15 0.15 0.1 12
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^0.9 run particle minecraft:crit ~ ~0.8 ~ 0.1 0.1 0.1 0.15 4

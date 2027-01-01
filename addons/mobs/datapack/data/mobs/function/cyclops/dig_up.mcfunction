playsound minecraft:block.stone.break hostile @a ~ ~ ~ 1.4 0.6
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 run particle minecraft:block{block_state:"minecraft:stone"} ~ ~0.2 ~ 0.6 0.2 0.6 0.1 60

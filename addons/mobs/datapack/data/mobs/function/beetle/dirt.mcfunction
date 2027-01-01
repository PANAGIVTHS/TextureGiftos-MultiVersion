playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 1 0.8
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^0.8 run particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 0.3 0.1 0.3 0.1 20

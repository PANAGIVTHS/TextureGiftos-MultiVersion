playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 0.8 1
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 run particle minecraft:block{block_state:"minecraft:dirt"} ^ ^0.1 ^0.8 0.2 0.1 0.2 0.1 18

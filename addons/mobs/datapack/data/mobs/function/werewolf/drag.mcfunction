playsound minecraft:block.gravel.hit hostile @a ~ ~ ~ 1 0.6
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 run particle minecraft:block{block_state:"minecraft:dirt"} ^ ^0.1 ^1.4 0.4 0 0.4 0.1 14

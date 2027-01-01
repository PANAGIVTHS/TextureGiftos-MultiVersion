playsound minecraft:block.gravel.break hostile @a ~ ~ ~ 1.4 0.6
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 run particle minecraft:block{block_state:"minecraft:dirt"} ^0.3 ^0.1 ^-0.6 0.2 0.1 0.2 0.1 14

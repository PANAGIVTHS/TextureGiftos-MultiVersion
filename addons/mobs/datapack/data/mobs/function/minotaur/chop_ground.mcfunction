playsound minecraft:block.anvil.land hostile @a ~ ~ ~ 0.6 0.6
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.6 run particle minecraft:block{block_state:"minecraft:dirt"} ~ ~0.2 ~ 0.8 0.1 0.8 0.1 40

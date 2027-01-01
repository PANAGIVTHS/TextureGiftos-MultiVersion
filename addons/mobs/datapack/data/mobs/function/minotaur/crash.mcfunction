playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1 0.7
playsound minecraft:entity.goat.ram_impact hostile @a ~ ~ ~ 2 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^1.8 ^1.2 0.6 0.6 0.6 0.3 70

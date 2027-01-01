playsound minecraft:entity.generic.eat hostile @a ~ ~ ~ 1.4 0.5
playsound minecraft:entity.turtle.egg_crack hostile @a ~ ~ ~ 1 0.6
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.3 ^1.7 run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~ ~ 0.3 0.1 0.3 0.1 12

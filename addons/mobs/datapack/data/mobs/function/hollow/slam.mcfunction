# The glass holds. This time
playsound minecraft:block.glass.hit hostile @a ~ ~1 ~ 2 0.6
playsound minecraft:entity.zombie.attack_iron_door hostile @a ~ ~1 ~ 1.2 0.6
playsound minecraft:entity.creaking.attack hostile @a ~ ~1 ~ 1.4 0.6
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.8 ^0.8 run particle minecraft:block{block_state:"minecraft:glass"} ~ ~ ~ 0.5 0.5 0.5 0.05 24
execute as @a[distance=..8] at @s run rotate @s ~1.5 ~-2

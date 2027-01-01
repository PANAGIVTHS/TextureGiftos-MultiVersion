playsound minecraft:block.anvil.land hostile @a ~ ~ ~ 1 0.5
tag @s add mobs.locked
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.6 run particle minecraft:lava ~ ~0.1 ~ 0.3 0 0.3 0 14

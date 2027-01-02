playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 2 0.6
playsound minecraft:block.stone.hit hostile @a ~ ~ ~ 2 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^-0.6 ^0.1 ^1.3 run particle minecraft:block{block_state:"minecraft:dirt"} ~ ~ ~ 0.2 0.1 0.2 0.1 8
# Down there it can be heard as if it were right above them
execute positioned ~-12 ~-16 ~-12 as @a[dx=23,dy=14,dz=23] at @s run playsound minecraft:block.rooted_dirt.break hostile @s ~ ~2 ~ 1 0.5

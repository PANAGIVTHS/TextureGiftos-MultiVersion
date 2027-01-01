# Every tick: they follow behind it
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^-0.4 ^0.05 ^-2.2 run tp @n[type=mannequin,tag=mobs.corpse,distance=..24] ~ ~ ~ ~ 0
execute if score #beat4 mobs.time matches 0 unless score @s mobs.gait matches 9 on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^-0.4 ^0.1 ^-2.2 run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~ ~ 0.2 0 0.2 0 2

playsound minecraft:item.axe.strip hostile @a ~ ~ ~ 1 0.6
playsound minecraft:entity.slime.squish_small hostile @a ~ ~ ~ 1.2 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^-1.5 ^1 run particle minecraft:block{block_state:"minecraft:nether_wart_block"} ~ ~ ~ 0.2 0.1 0.2 0.1 14

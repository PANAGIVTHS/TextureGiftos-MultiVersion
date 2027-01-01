# Two arms, out of the back
playsound minecraft:entity.slime.squish hostile @a ~ ~ ~ 1.4 0.5
playsound minecraft:entity.player.hurt_sweet_berry_bush hostile @a ~ ~ ~ 1.2 0.5
execute rotated as @s rotated ~ 0 positioned ^ ^1.4 ^-0.3 run particle minecraft:block{block_state:"minecraft:nether_wart_block"} ~ ~ ~ 0.15 0.2 0.15 0.1 30

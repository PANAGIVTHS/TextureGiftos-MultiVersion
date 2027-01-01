function mobs:rig/strike {ahead:2.5,range:2.3,damage:$MINOTAUR_CHOP}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.6 run particle minecraft:block{block_state:"minecraft:dirt"} ~ ~0.1 ~ 0.7 0.1 0.7 0.2 40
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.6 0.9
playsound minecraft:block.anvil.land hostile @a ~ ~ ~ 0.5 0.6

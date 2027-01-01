function mobs:rig/strike {ahead:2.6,range:2.9,damage:$WARDEN_SMASH}
playsound minecraft:item.mace.smash_ground_heavy hostile @a ~ ~ ~ 2 0.5
playsound minecraft:block.bell.use hostile @a ~ ~ ~ 1 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.6 run particle minecraft:block{block_state:"minecraft:soul_soil"} ~ ~0.1 ~ 1.4 0.1 1.4 0.1 110
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.6 run particle minecraft:explosion ~ ~0.3 ~ 0.5 0.1 0.5 0 3

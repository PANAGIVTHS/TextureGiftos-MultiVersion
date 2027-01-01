function mobs:rig/strike {ahead:3.6,range:2.9,damage:$WYRM_SLAM}
playsound minecraft:item.mace.smash_ground_heavy hostile @a ~ ~ ~ 2 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^3.6 run particle minecraft:block{block_state:"minecraft:basalt"} ~ ~0.2 ~ 1.5 0.2 1.5 0.1 120
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^3.6 run particle minecraft:explosion ~ ~0.3 ~ 0.8 0.1 0.8 0 4

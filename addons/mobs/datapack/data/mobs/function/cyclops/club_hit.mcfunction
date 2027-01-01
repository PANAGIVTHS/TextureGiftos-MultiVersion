function mobs:rig/strike {ahead:2.8,range:2.4,damage:$CYCLOPS_CLUB}
playsound minecraft:item.mace.smash_ground_heavy hostile @a ~ ~ ~ 1.6 0.6
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.8 run particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 1.1 0.1 1.1 0.1 90
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.8 run particle minecraft:explosion ~ ~0.3 ~ 0.3 0.1 0.3 0 2

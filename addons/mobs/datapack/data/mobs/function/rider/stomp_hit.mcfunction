function mobs:rig/strike {ahead:1.8,range:2.8,damage:$RIDER_STOMP}
playsound minecraft:item.mace.smash_ground_heavy hostile @a ~ ~ ~ 1.5 0.7
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.8 run particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 1.3 0.1 1.3 0.1 90
effect give @e[tag=mobs.struck,distance=..12] slowness 2 1

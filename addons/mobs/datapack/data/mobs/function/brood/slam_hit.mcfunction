function mobs:rig/strike {ahead:2.4,range:3.2,damage:$BROOD_SLAM}
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.8 0.9
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.4 run particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 1.56 0.1 1.56 0.1 78

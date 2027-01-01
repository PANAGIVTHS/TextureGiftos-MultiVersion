function mobs:rig/strike {ahead:1,range:1.8,damage:$SPIDER_SLAM}
playsound minecraft:entity.ravager.step hostile @a ~ ~ ~ 0.8 0.9
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1 run particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 0.6 0.1 0.6 0.1 30

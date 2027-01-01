function mobs:rig/strike {ahead:2.4,range:1.9,damage:$ARMOR_CLEAVE}
playsound minecraft:item.mace.smash_ground hostile @a ~ ~ ~ 1.2 0.9
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.6 run particle minecraft:block{block_state:"minecraft:cobblestone"} ~ ~0.1 ~ 0.5 0.1 0.9 0.1 60

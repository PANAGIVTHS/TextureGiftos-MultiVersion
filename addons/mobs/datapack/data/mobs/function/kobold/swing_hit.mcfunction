function mobs:rig/strike {ahead:1.1,range:1.6,damage:$KOBOLD_SWING}
playsound minecraft:item.trident.hit hostile @a ~ ~ ~ 0.5 1.5
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

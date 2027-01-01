function mobs:rig/strike {ahead:1.2,range:1.7,damage:$HARPY_RAKE}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 0.7 1.3
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

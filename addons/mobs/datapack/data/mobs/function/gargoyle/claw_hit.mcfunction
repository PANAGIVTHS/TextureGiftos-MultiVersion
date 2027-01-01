function mobs:rig/strike {ahead:1.6,range:2,damage:$GARGOYLE_CLAW}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1 0.7
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

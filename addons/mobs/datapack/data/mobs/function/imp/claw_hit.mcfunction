function mobs:rig/strike {ahead:1.1,range:1.5,damage:$IMP_CLAW}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 0.6 1.6
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

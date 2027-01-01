function mobs:rig/strike {ahead:2.1,range:2.3,damage:$ANTLERED_CLAW}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.1 0.8
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

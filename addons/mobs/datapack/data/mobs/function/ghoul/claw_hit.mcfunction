function mobs:rig/strike {ahead:1.2,range:1.6,damage:$GHOUL_CLAW}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 0.8 1.1
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

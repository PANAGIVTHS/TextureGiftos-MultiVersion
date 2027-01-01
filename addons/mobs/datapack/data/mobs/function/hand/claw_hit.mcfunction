function mobs:rig/strike {ahead:0.8,range:1.4,damage:$HAND_CLAW}
playsound minecraft:entity.fox.bite hostile @a ~ ~ ~ 0.6 1.3
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

function mobs:rig/strike {ahead:1.4,range:1.8,damage:$MANDRAKE_WHIP}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 0.7 1.5
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

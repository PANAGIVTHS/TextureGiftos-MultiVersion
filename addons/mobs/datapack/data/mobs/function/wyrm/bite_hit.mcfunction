function mobs:rig/strike {ahead:2.6,range:2.1,damage:$WYRM_BITE}
playsound minecraft:entity.evoker_fangs.attack hostile @a ~ ~ ~ 1.6 0.5
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

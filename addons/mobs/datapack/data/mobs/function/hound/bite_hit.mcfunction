function mobs:rig/strike {ahead:1.3,range:1.5,damage:$HOUND_BITE}
playsound minecraft:entity.evoker_fangs.attack hostile @a ~ ~ ~ 0.6 1.5
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

function mobs:rig/strike {ahead:2.6,range:2.2,damage:$BROOD_BITE}
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @e[tag=mobs.struck,distance=..12] poison 5 0
playsound minecraft:entity.evoker_fangs.attack hostile @a ~ ~ ~ 1.1199999999999999 0.7
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

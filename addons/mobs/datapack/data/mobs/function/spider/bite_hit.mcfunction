function mobs:rig/strike {ahead:1.1,range:1.5,damage:$SPIDER_BITE}
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @e[tag=mobs.struck,distance=..12] poison 3 0
playsound minecraft:entity.evoker_fangs.attack hostile @a ~ ~ ~ 0.5599999999999999 1.2
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

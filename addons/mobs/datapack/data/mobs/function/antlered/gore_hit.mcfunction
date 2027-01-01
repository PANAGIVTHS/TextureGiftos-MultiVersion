# Up into the air with you
function mobs:rig/strike {ahead:2.2,range:2.2,damage:$ANTLERED_GORE}
playsound minecraft:entity.goat.ram_impact hostile @a ~ ~ ~ 1.4 0.5
effect give @e[tag=mobs.struck,distance=..12] levitation 1 13 true
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

# The horn throws you up
function mobs:rig/strike {ahead:1.5,range:1.7,damage:$BEETLE_GORE}
playsound minecraft:entity.goat.ram_impact hostile @a ~ ~ ~ 1 0.7
effect give @e[tag=mobs.struck,distance=..12] levitation 1 9 true
execute at @e[tag=mobs.struck,distance=..12] run particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.2 0.3 0.2 0 12

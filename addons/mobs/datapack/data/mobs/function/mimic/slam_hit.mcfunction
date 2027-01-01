playsound minecraft:block.barrel.close hostile @a ~ ~ ~ 2 0.5
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.4 1.3
particle minecraft:block{block_state:"minecraft:oak_planks"} ~ ~0.2 ~ 1.3 0.1 1.3 0.15 60
function mobs:rig/quake {range:2.8,damage:$MIMIC_SLAM}

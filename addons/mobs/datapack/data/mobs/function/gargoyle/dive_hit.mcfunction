function mobs:rig/strike {ahead:0.6,range:3,damage:$GARGOYLE_DIVE}
playsound minecraft:item.mace.smash_ground_heavy hostile @a ~ ~ ~ 1.5 0.7
particle minecraft:block{block_state:"minecraft:deepslate"} ~ ~0.1 ~ 1.3 0.1 1.3 0.1 90
particle minecraft:explosion ~ ~0.3 ~ 0.6 0.1 0.6 0 3

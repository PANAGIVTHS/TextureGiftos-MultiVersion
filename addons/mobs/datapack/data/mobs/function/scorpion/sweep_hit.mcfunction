function mobs:rig/quake {range:3.2,damage:$SCORPION_SWEEP}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1 0.8
particle minecraft:block{block_state:"minecraft:sand"} ~ ~0.3 ~ 1.4 0.1 1.4 0.1 40

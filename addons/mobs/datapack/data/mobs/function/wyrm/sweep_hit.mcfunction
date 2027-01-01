function mobs:rig/quake {range:5,damage:$WYRM_SWEEP}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.6 0.4
particle minecraft:block{block_state:"minecraft:basalt"} ~ ~0.6 ~ 2.5 0.2 2.5 0.1 60

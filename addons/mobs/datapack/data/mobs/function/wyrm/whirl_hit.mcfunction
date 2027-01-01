function mobs:rig/quake {range:6.5,damage:$WYRM_WHIRL}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 2 0.4
particle minecraft:sweep_attack ~ ~1 ~ 4 0.2 4 0 14
particle minecraft:block{block_state:"minecraft:basalt"} ~ ~0.2 ~ 4 0.1 4 0.1 90

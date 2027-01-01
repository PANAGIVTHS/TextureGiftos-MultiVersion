function mobs:rig/quake {range:3,damage:$SCARECROW_SPIN}
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1 0.9
particle minecraft:block{block_state:"minecraft:hay_block"} ~ ~1 ~ 1.2 0.4 1.2 0.1 30

function mobs:rig/quake {range:4,damage:$WARDEN_ERUPT}
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1.5 0.6
particle minecraft:block{block_state:"minecraft:soul_soil"} ~ ~0.5 ~ 1.5 0.6 1.5 0.1 160
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..4.5] levitation 1 5 true

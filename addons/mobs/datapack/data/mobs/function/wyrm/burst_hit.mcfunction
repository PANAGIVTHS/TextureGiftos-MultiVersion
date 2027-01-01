function mobs:wyrm/up
function mobs:rig/quake {range:3.6,damage:$WYRM_BURST}
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1.8 0.6
particle minecraft:block{block_state:"minecraft:basalt"} ~ ~0.6 ~ 1.4 0.8 1.4 0.1 170
particle minecraft:lava ~ ~0.5 ~ 1 0.4 1 0 20
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..3.8] levitation 1 6 true

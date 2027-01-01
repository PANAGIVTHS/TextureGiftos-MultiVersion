playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.7 0.7
playsound minecraft:entity.ravager.step hostile @a ~ ~ ~ 2 0.5
particle minecraft:block{block_state:"minecraft:dirt"} ~ ~0.1 ~ 2.4 0.1 2.4 0.2 130
function mobs:rig/quake {range:4.8,damage:$MINOTAUR_STOMP}
effect give @a[distance=..4.8,gamemode=!creative,gamemode=!spectator] slowness 2 2

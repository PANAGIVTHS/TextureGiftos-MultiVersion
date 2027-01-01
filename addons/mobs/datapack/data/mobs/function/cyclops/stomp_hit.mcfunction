function mobs:rig/quake {range:4.5,damage:$CYCLOPS_STOMP}
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1 0.7
particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 2.2 0.1 2.2 0.1 120
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..4.5] slowness 2 2 true

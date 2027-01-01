playsound minecraft:block.gravel.break hostile @a ~ ~ ~ 1.2 0.5
particle minecraft:block{block_state:"minecraft:gravel"} ~ ~0.2 ~ 0.8 0.1 0.8 0.1 26
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..10] run playsound minecraft:entity.ravager.step hostile @a ~ ~ ~ 1 0.5

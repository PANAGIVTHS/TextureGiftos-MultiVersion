# You cannot help it
playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.6 0.707
playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.6 1.06
playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.6 1.414
execute as @a[gamemode=!creative,gamemode=!spectator,distance=..10] run function mobs:piper/danced
particle minecraft:note ~ ~2 ~ 0.8 0.4 0.8 1 14

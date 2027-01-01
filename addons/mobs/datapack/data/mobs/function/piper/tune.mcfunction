# A few notes. The rats like it
execute store result score #note mobs.x run random value 1..6
execute if score #note mobs.x matches 1 run playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.2 0.707
execute if score #note mobs.x matches 2 run playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.2 0.794
execute if score #note mobs.x matches 3 run playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.2 0.944
execute if score #note mobs.x matches 4 run playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.2 1.06
execute if score #note mobs.x matches 5 run playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.2 1.19
execute if score #note mobs.x matches 6 run playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.2 1.414
particle minecraft:note ~ ~2 ~ 0.3 0.2 0.3 1 2
execute at @e[type=mannequin,tag=mobs.piped,distance=..16] run particle minecraft:note ~ ~0.7 ~ 0.2 0.1 0.2 1 1

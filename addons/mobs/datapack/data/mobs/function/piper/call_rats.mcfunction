# More of them come out of the walls
playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.4 1.414
playsound minecraft:block.note_block.flute hostile @a ~ ~ ~ 1.4 1.19
playsound minecraft:entity.silverfish.ambient hostile @a ~ ~ ~ 1.3 0.8
execute store result score #rats mobs.x if entity @e[type=mannequin,tag=mobs.rats,distance=..32]
execute if score #rats mobs.x matches 3.. run return run tag @e[type=mannequin,tag=mobs.piped,distance=..32] add mobs.called
execute positioned ~1.6 ~ ~-1.2 if block ~ ~1 ~ #mobs:open run function mobs:piper/rat
execute if entity @s[tag=mobs.natural] run tag @e[type=mannequin,tag=mobs.piped,distance=..6] add mobs.natural
tag @e[type=mannequin,tag=mobs.piped,distance=..32] add mobs.called

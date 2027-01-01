playsound minecraft:entity.wolf_big.whine hostile @a ~ ~ ~ 3 0.5
playsound minecraft:entity.goat.screaming.ambient hostile @a ~ ~ ~ 1 0.5
execute if entity @s[type=mannequin,tag=mobs.howling] run function mobs:antlered/wolves

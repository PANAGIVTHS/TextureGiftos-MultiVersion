# Everyone of the band hears that, and fights harder
playsound minecraft:item.goat_horn.sound.2 hostile @a ~ ~ ~ 3 0.8
swing @s offhand
effect give @e[type=mannequin,tag=mobs.band,distance=..40] strength 12 0
effect give @e[type=mannequin,tag=mobs.band,distance=..40] speed 12 0
tag @e[type=mannequin,tag=mobs.band,distance=..40] remove mobs.bribed
particle minecraft:angry_villager ~ ~2.4 ~ 0.4 0.3 0.4 0 6

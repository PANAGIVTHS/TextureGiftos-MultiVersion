# Everyone of its kind hears that, and gets wilder
playsound minecraft:entity.wolf_big.howl hostile @a ~ ~ ~ 4 0.7
playsound minecraft:entity.wolf.howl hostile @a ~ ~ ~ 4 0.6
effect give @e[type=mannequin,tag=mobs.werewolf,distance=..40] speed 15 1 true
effect give @e[type=mannequin,tag=mobs.werewolf,distance=..40] strength 15 0 true
execute as @e[type=mannequin,tag=mobs.werewolf,distance=..40] run function mobs:more/heal {by:25,to:100}
scoreboard players set @e[type=mannequin,tag=mobs.werewolf,distance=..40] mobs.wait 1
particle minecraft:angry_villager ~ ~2.6 ~ 0.4 0.3 0.4 0 6

# Nobody runs while he is there
playsound minecraft:entity.ravager.roar hostile @a ~ ~ ~ 1 1.2
effect give @e[type=mannequin,tag=mobs.band,distance=..24] resistance 8 0
execute as @e[type=mannequin,tag=mobs.band,distance=..24] run function mobs:more/heal {by:35,to:90}
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..8] weakness 5 0
particle minecraft:angry_villager ~ ~2.3 ~ 0.5 0.2 0.5 0 5

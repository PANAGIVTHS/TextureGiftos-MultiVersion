# A row of dead horses runs through here. Stand between two of them
playsound minecraft:item.goat_horn.sound.6 hostile @a ~ ~ ~ 4 0.5
playsound minecraft:entity.skeleton_horse.ambient hostile @a ~ ~ ~ 3 0.5
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..40] at @s rotated as @s run function mobs:rider/stampede_at

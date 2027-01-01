# Fire falls on whoever hurt one of them
swing @s mainhand
playsound minecraft:item.firecharge.use hostile @a ~ ~ ~ 1 0.6
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..20] at @s run function mobs:pilgrim/smitten

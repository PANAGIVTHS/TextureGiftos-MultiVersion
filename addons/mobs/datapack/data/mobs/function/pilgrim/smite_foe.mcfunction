# The same for a zombie or the like
swing @s mainhand
playsound minecraft:item.firecharge.use hostile @a ~ ~ ~ 1 0.6
execute as @n[type=#mobs:foes,tag=!mobs.minion,distance=..16] at @s run function mobs:pilgrim/smitten

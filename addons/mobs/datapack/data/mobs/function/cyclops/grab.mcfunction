# The next sheep or whatever it is
playsound minecraft:entity.ravager.attack hostile @a ~ ~ ~ 1 0.8
execute as @n[type=#mobs:livestock,distance=..4] at @s run function mobs:cyclops/eaten

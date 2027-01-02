# The next sheep or whatever it is
playsound minecraft:entity.ravager.attack hostile @a ~ ~ ~ 1 0.8
tag @s remove mobs.full
execute if entity @e[type=#mobs:livestock,distance=..4] run tag @s add mobs.full
execute as @n[type=#mobs:livestock,distance=..4] at @s run function mobs:cyclops/eaten

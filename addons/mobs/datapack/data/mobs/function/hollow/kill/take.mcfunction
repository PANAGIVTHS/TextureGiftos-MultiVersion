# It takes them by the foot
tag @s remove mobs.locked
tag @s remove mobs.busy
execute if entity @e[type=mannequin,tag=mobs.corpse,distance=..12] run tag @s add mobs.drags
playsound minecraft:block.roots.break hostile @a ~ ~ ~ 2 0.5

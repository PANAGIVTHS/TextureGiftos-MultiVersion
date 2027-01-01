# What is left of the wolves comes
tag @s remove mobs.howling
execute store result score #pack mobs.x if entity @e[type=mannequin,tag=mobs.hound,distance=..40]
execute if score #pack mobs.x matches 3.. run return 0
execute positioned ~3.5 ~ ~1.5 if block ~ ~1 ~ #mobs:open run function mobs:antlered/wolf
execute positioned ~-3.5 ~ ~1.5 if block ~ ~1 ~ #mobs:open run function mobs:antlered/wolf

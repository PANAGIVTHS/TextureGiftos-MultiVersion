# As whoever cut one, at them
tag @s add mobs.feller
scoreboard players set @e[type=mannequin,tag=mobs.antlered,distance=..40] mobs.sig 1
execute at @e[type=mannequin,tag=mobs.antlered,distance=..40] run playsound minecraft:entity.warden.nearby_close hostile @a ~ ~ ~ 2 0.5

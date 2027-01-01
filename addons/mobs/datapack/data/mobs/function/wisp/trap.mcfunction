# It did not
playsound minecraft:entity.witch.celebrate hostile @a ~ ~ ~ 1 1.7
playsound minecraft:entity.allay.hurt hostile @a ~ ~ ~ 1 0.5
particle minecraft:soul ~ ~1 ~ 0.5 0.5 0.5 0.08 30
execute store result score #dead mobs.x if entity @e[type=mannequin,tag=mobs.ghoul,distance=..32]
execute if score #dead mobs.x matches 3.. run return 0
execute positioned ~2.5 ~ ~1 if block ~ ~1 ~ #mobs:open run function mobs:more/raise
execute positioned ~-2 ~ ~2 if block ~ ~1 ~ #mobs:open run function mobs:more/raise

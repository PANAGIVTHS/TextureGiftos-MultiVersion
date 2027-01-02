# His knights come out of the ash
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 0.8 0.7
playsound minecraft:event.raid.horn hostile @a ~ ~ ~ 20 0.6
execute store result score #knights mobs.x if entity @e[type=mannequin,tag=mobs.vassal,distance=..48]
execute if score #knights mobs.x matches 3.. run return 0
execute positioned ~4 ~ ~ if block ~ ~1 ~ #mobs:open run function mobs:king/vassal
execute positioned ~-4 ~ ~ if block ~ ~1 ~ #mobs:open run function mobs:king/vassal
# Those of a king in his arena do not stay when everybody leaves
execute if entity @s[tag=mobs.at_site] run tag @e[type=mannequin,tag=mobs.vassal,distance=..8] add mobs.natural

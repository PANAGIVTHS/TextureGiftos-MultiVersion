# His hounds
playsound minecraft:entity.wolf_sad.howl hostile @a ~ ~ ~ 3 0.5
execute store result score #pack mobs.x if entity @e[type=mannequin,tag=mobs.hound,distance=..40]
execute if score #pack mobs.x matches 3.. run return 0
execute positioned ~3.5 ~ ~1 if block ~ ~1 ~ #mobs:open run function mobs:rider/hound
execute positioned ~-3.5 ~ ~1 if block ~ ~1 ~ #mobs:open run function mobs:rider/hound

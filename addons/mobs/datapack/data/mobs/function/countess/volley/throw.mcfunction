function mobs:shots/start {kind:"blood",up:1.9,ahead:1,life:40,turn:0}
execute if entity @s[tag=mobs.broken] run function mobs:shots/start {kind:"blood",up:1.9,ahead:1,life:40,turn:-13}
execute if entity @s[tag=mobs.broken] run function mobs:shots/start {kind:"blood",up:1.9,ahead:1,life:40,turn:13}
playsound minecraft:entity.evoker.cast_spell hostile @a ~ ~ ~ 0.8 1.4

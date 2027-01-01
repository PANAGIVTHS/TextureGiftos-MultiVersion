function mobs:shots/start {kind:"slag",up:4.6,ahead:1.5,life:50,turn:0}
execute if entity @s[tag=mobs.broken] run function mobs:shots/start {kind:"slag",up:4.6,ahead:1.5,life:50,turn:-15}
execute if entity @s[tag=mobs.broken] run function mobs:shots/start {kind:"slag",up:4.6,ahead:1.5,life:50,turn:15}
playsound minecraft:entity.blaze.shoot hostile @a ~ ~ ~ 1.5 0.5

function mobs:shots/start {kind:"spear",up:3.2,ahead:1.6,life:46,turn:0}
execute if entity @s[tag=mobs.broken] run function mobs:shots/start {kind:"spear",up:3.2,ahead:1.6,life:46,turn:-16}
execute if entity @s[tag=mobs.broken] run function mobs:shots/start {kind:"spear",up:3.2,ahead:1.6,life:46,turn:16}
playsound minecraft:item.trident.throw hostile @a ~ ~ ~ 1.6 0.6

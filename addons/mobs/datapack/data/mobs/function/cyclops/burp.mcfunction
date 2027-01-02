playsound minecraft:entity.player.burp hostile @a ~ ~ ~ 1.5 0.5
execute if entity @s[tag=mobs.full] run function mobs:more/heal {by:75,to:75}
execute if entity @s[tag=mobs.full] run particle minecraft:heart ~ ~4 ~ 0.7 0.5 0.7 0 12

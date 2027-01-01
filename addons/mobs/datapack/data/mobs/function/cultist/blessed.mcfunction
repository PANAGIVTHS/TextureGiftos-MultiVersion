playsound minecraft:block.beacon.power_select hostile @a ~ ~ ~ 0.8 0.5
effect give @e[type=mannequin,tag=mobs.cultist,distance=..14] absorption 20 0 true
effect give @e[type=mannequin,tag=mobs.cultist,distance=..14] speed 8 0 true
execute at @e[type=mannequin,tag=mobs.cultist,distance=..14] run particle minecraft:dust{color:[0.8,0.0,0.05],scale:1.4} ~ ~1 ~ 0.3 0.6 0.3 0 16

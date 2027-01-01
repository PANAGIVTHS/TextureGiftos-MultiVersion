playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.8 1.4
playsound minecraft:entity.splash_potion.break hostile @a ~ ~ ~ 1 0.8
particle minecraft:item_slime ~ ~1 ~ 0.5 0.6 0.5 0.2 60
particle minecraft:dust{color:[0.45,0.9,0.3],scale:2} ~ ~1 ~ 0.8 0.6 0.8 0 50
effect give @e[distance=..3.5,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] poison 5 0

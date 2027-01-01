# What was in it?
playsound minecraft:entity.splash_potion.break hostile @a ~ ~ ~ 1 1
execute store result score #brew mobs.x run random value 1..3
execute if score #brew mobs.x matches 1 run effect give @e[distance=..3,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] poison 6 0
execute if score #brew mobs.x matches 2 run effect give @e[distance=..3,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] slowness 6 2
execute if score #brew mobs.x matches 3 run effect give @e[distance=..3,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] weakness 8 0
execute if score #brew mobs.x matches 1 run particle minecraft:dust{color:[0.4,0.85,0.2],scale:2.2} ~ ~0.5 ~ 1.2 0.4 1.2 0 50
execute if score #brew mobs.x matches 2 run particle minecraft:dust{color:[0.35,0.5,0.8],scale:2.2} ~ ~0.5 ~ 1.2 0.4 1.2 0 50
execute if score #brew mobs.x matches 3 run particle minecraft:dust{color:[0.6,0.25,0.7],scale:2.2} ~ ~0.5 ~ 1.2 0.4 1.2 0 50
execute as @e[distance=..3,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $HAG_FLASK minecraft:magic by @n[type=mannequin,tag=mobs.hag,distance=..64]
kill @s

# As one of the shots of these mobs, at it
execute if entity @s[tag=mobs.shot_fire] run particle minecraft:flame ~ ~ ~ 0.12 0.12 0.12 0.01 7
execute if entity @s[tag=mobs.shot_fire] run particle minecraft:lava ~ ~ ~ 0 0 0 0 1
execute if entity @s[tag=mobs.shot_feather] run particle minecraft:dust{color:[0.36,0.25,0.42],scale:1.3} ~ ~ ~ 0.05 0.05 0.05 0 4
execute if entity @s[tag=mobs.shot_feather] run particle minecraft:crit ~ ~ ~ 0 0 0 0.02 2
execute if entity @s[tag=mobs.shot_blood] run particle minecraft:dust{color:[0.78,0.03,0.09],scale:1.7} ~ ~ ~ 0.1 0.1 0.1 0 7
execute if entity @s[tag=mobs.shot_acid] run particle minecraft:dust{color:[0.55,0.85,0.2],scale:1.4} ~ ~ ~ 0.1 0.1 0.1 0 6

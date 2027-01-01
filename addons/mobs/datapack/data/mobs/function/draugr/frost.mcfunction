# The cold in his axe
swing @s mainhand
playsound minecraft:block.glass.break hostile @a ~ ~ ~ 0.8 1.5
tag @s add mobs.attacker
execute rotated ~ 0 positioned ^ ^ ^1.6 as @e[distance=..2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:draugr/frosted
tag @s remove mobs.attacker
execute rotated ~ 0 positioned ^ ^ ^1.6 run particle minecraft:snowflake ~ ~0.8 ~ 0.7 0.4 0.7 0.05 35
execute rotated ~ 0 positioned ^ ^ ^1.6 run particle minecraft:block{block_state:"minecraft:blue_ice"} ~ ~0.2 ~ 0.7 0.1 0.7 0.1 35

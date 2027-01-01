# From them to it
scoreboard players remove #ray mobs.x 1
particle minecraft:dust{color:[0.25,0.95,0.85],scale:0.9} ~ ~ ~ 0.05 0.05 0.05 0 2
execute if score #ray mobs.x matches ..0 run return 0
execute if entity @s[distance=..1.6] run return 0
execute positioned ^ ^ ^0.4 run function mobs:necromancer/beam

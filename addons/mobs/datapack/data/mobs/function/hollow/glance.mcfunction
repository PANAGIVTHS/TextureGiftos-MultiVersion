tag @s add mobs.noticing
tag @s add mobs.noticed
# Its face in the window is there to be seen
execute if entity @s[tag=mobs.at_corner,tag=mobs.posing] if predicate {condition:"random_chance",type:"random_chance",chance:0.6} run return 0
execute unless entity @s[tag=mobs.at_window,tag=mobs.posing] run scoreboard players add @s mobs.glance 1
execute if score @s mobs.glance matches 1..2 run playsound minecraft:ambient.cave hostile @a[distance=..32] ~ ~ ~ 0.8 0.6
execute if score @s mobs.glance matches 3..4 run playsound minecraft:entity.creaking.freeze hostile @a[distance=..32] ~ ~ ~ 1.6 0.5
execute if score @s mobs.glance matches 5.. run playsound minecraft:entity.creaking.activate hostile @a[distance=..32] ~ ~ ~ 1.6 0.5

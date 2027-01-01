# A second of warning
execute if score @s mobs.time matches 15.. if score #beat4 mobs.time matches 0 run particle minecraft:block{block_state:"minecraft:soul_soil"} ~ ~0.1 ~ 0.45 0.05 0.45 0.1 12
execute if score @s mobs.time matches 15.. if score #beat4 mobs.time matches 0 run particle minecraft:soul ~ ~0.1 ~ 0.3 0.02 0.3 0.02 1
execute if score @s mobs.time matches 15.. if score #beat8 mobs.time matches 0 run playsound minecraft:block.rooted_dirt.step hostile @a ~ ~ ~ 1 0.6
execute if score @s mobs.time matches 14 run function mobs:zones/grab
execute if score @s mobs.time matches 13 run function mobs:zones/reach
execute if score @s mobs.time matches 5 run function mobs:zones/back

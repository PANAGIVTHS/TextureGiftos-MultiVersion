attribute @s movement_speed modifier remove mobs:low
execute if score #low mobs.low matches 1 run attribute @s movement_speed modifier add mobs:low -0.35 add_multiplied_total
execute if score #low mobs.low matches 2 run attribute @s movement_speed modifier add mobs:low -0.72 add_multiplied_total

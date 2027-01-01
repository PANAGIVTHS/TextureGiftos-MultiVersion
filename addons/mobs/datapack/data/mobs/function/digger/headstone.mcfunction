execute store result score #stone mobs.x run random value 1..4
execute if score #stone mobs.x matches 1 run setblock ^ ^ ^2 mossy_cobblestone_wall
execute if score #stone mobs.x matches 2 run setblock ^ ^ ^2 cobbled_deepslate_wall
execute if score #stone mobs.x matches 3.. if entity @s[y_rotation=-45..44] run setblock ^ ^ ^2 mossy_stone_brick_stairs[facing=south]
execute if score #stone mobs.x matches 3.. if entity @s[y_rotation=45..134] run setblock ^ ^ ^2 mossy_stone_brick_stairs[facing=west]
execute if score #stone mobs.x matches 3.. if entity @s[y_rotation=135..180] run setblock ^ ^ ^2 mossy_stone_brick_stairs[facing=north]
execute if score #stone mobs.x matches 3.. if entity @s[y_rotation=-180..-136] run setblock ^ ^ ^2 mossy_stone_brick_stairs[facing=north]
execute if score #stone mobs.x matches 3.. if entity @s[y_rotation=-135..-46] run setblock ^ ^ ^2 mossy_stone_brick_stairs[facing=east]
execute store result score #gift mobs.x run random value 1..6
execute if score #gift mobs.x matches 1 run setblock ^ ^ ^1 dead_bush
execute if score #gift mobs.x matches 2 run setblock ^ ^ ^1 poppy
execute if score #gift mobs.x matches 3 run setblock ~ ~ ~ candle[lit=true]
execute if score #gift mobs.x matches 4 run setblock ^ ^ ^1 allium
tag @s remove mobs.tomb_new

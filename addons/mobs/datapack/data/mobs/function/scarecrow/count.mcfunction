# How many crops this player has cut
scoreboard players set #cut mobs.x 0
scoreboard players operation #cut mobs.x += @s mobs.cut_wheat
scoreboard players operation #cut mobs.x += @s mobs.cut_carrots
scoreboard players operation #cut mobs.x += @s mobs.cut_potatoes
scoreboard players operation #cut mobs.x += @s mobs.cut_beetroots
execute if score #cut mobs.x > @s mobs.reaped run function mobs:scarecrow/robbed
scoreboard players operation @s mobs.reaped = #cut mobs.x

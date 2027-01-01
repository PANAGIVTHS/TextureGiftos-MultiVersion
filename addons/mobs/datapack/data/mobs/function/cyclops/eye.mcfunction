execute store result score #hp mobs.x run data get entity @s Health
execute unless score @s mobs.was_hp matches 1.. run scoreboard players operation @s mobs.was_hp = #hp mobs.x
execute if score #hp mobs.x > @s mobs.was_hp run scoreboard players operation @s mobs.was_hp = #hp mobs.x
scoreboard players operation #lost mobs.x = @s mobs.was_hp
scoreboard players operation #lost mobs.x -= #hp mobs.x
execute if score #lost mobs.x matches 40.. run function mobs:cyclops/blinded

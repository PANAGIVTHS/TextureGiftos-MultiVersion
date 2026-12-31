# Minecraft's own crit: hitting something while falling
advancement revoke @s only damage_numbers:attack
execute unless predicate damage_numbers:in_air run return 0
execute store result score #fall damage_numbers run data get entity @s fall_distance 100
execute if score #fall damage_numbers matches 1.. run tag @s add damage_numbers.falling

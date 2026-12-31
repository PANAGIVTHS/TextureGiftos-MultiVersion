# Runs as the player: what the sword's enchantments do to everything the cut hits
execute store result score #knockback dragonslayer run data get entity @s SelectedItem.components."minecraft:enchantments"."minecraft:knockback"
execute store result score #fire dragonslayer run data get entity @s SelectedItem.components."minecraft:enchantments"."minecraft:fire_aspect" 80
scoreboard players operation #enchanted dragonslayer = #knockback dragonslayer
scoreboard players operation #enchanted dragonslayer += #fire dragonslayer
execute if score #knockback dragonslayer matches 1.. summon minecraft:marker run function dragonslayer:cut/direction

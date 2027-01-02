# As a player near a closed mimic
execute anchored eyes facing entity @e[tag=mobs.dodger,limit=1] feet anchored feet positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 if entity @s[distance=..0.45] run attribute @s entity_interaction_range modifier add mobs:chest 1.5 add_value
execute store success score #x mobs.x run attribute @s entity_interaction_range modifier value get mobs:chest
execute if score #x mobs.x matches 1 run tag @s add mobs.reaches

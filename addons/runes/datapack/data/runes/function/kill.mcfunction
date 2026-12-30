advancement revoke @s only runes:kill
execute store result score #roll runes run random value 1..100
execute if score #roll runes matches ..$DROP_CHANCE run loot give @s loot runes:drop
execute if score #roll runes matches ..$DROP_CHANCE at @s run playsound minecraft:block.amethyst_block.resonate player @s ~ ~ ~ 1 1.4
execute if score #roll runes matches ..$DROP_CHANCE run title @s actionbar {"text":"You found a rune","color":"#F2DFB0"}

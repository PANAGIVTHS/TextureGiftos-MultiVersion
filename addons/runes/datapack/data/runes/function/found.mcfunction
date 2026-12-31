# Runs as a player who found a rune
$loot give @s loot runes:$(loot)
execute at @s run playsound minecraft:block.amethyst_block.resonate player @s ~ ~ ~ 1 1.4
title @s actionbar {"text":"You found a rune","color":"#F2DFB0"}

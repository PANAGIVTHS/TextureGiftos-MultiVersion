# Go forward from the player's eyes until there is a rune table without a marker
scoreboard players add #steps runes 1
execute if block ~ ~ ~ minecraft:barrel if data block ~ ~ ~ components."minecraft:custom_data".rune_table align xyz positioned ~0.5 ~0.5 ~0.5 unless entity @e[type=minecraft:marker,tag=runes.table,distance=..0.5] run return run function runes:table/create
execute if score #steps runes matches ..70 positioned ^ ^ ^0.1 run function runes:table/look

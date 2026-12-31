execute unless block ~ ~ ~ minecraft:barrel run return run function runes:table/broken
# A hopper would pull runes out of the sword
execute if block ~ ~-1 ~ minecraft:hopper run setblock ~ ~-1 ~ minecraft:air destroy
# Saving the items next to the marker only succeeds if something changed
execute store success score #changed runes run data modify entity @s data.items set from block ~ ~ ~ Items
execute if score #changed runes matches 0 if entity @s[tag=runes.ready] run return 0
tag @s add runes.ready
function runes:table/sword
function runes:table/wild
$FILL
data modify entity @s data.weapon set value {}
execute if score #sword runes matches 1 run data modify entity @s data.weapon set from block ~ ~ ~ Items[{Slot:10b}]
data modify entity @s data.items set from block ~ ~ ~ Items

# Another sword, or none: the old runes stay in the old sword. Show the runes of the new one.
execute store result entity @s data.sword int 1 run scoreboard players get #number runes
$CLEAR_SOCKETS
item replace block ~ ~ ~ container.19 with $FILLER
execute as @a[distance=..12] run function runes:table/clear_socketed
execute if score #sword runes matches 0 run return 0
# Forget the last sword first: a new sword has no list
data remove storage runes: list
data modify storage runes: list set from block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".runes.list
execute if data storage runes: list[0] run data modify block ~ ~ ~ Items append from storage runes: list[]
data remove storage runes: list

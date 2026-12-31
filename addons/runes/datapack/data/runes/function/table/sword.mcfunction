# Slot 10 holds any item with base stats, 8 slots hold its runes
scoreboard players set #sword runes 0
data remove storage runes: item
execute if items block ~ ~ ~ container.10 * run data modify storage runes: item set from block ~ ~ ~ Items[{Slot:10b}]
execute if data storage runes: item run function runes:find
execute if data storage runes: item run scoreboard players operation #sword runes = #has runes
execute if score #sword runes matches 0 if items block ~ ~ ~ container.10 * run function runes:table/eject {slot:10}

# Nothing but the table itself changes a weapon in this slot. So if it is not exactly the weapon
# from the last look, it is another one, even a copy.
data modify storage runes: now set value {}
execute if score #sword runes matches 1 run data modify storage runes: now set from block ~ ~ ~ Items[{Slot:10b}]
data modify storage runes: before set value {none:1b}
data modify storage runes: before set from entity @s data.weapon
execute store success score #other runes run data modify storage runes: before set from storage runes: now
execute if score #other runes matches 1 run function runes:table/swap
function runes:old/table
execute if score #sword runes matches 1 run function runes:table/collect

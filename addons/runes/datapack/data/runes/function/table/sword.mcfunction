# Slot 10 holds any item with base stats, 8 slots hold its runes
scoreboard players set #sword runes 0
data remove storage runes: item
execute if items block ~ ~ ~ container.10 * run data modify storage runes: item set from block ~ ~ ~ Items[{Slot:10b}]
execute if data storage runes: item run function runes:find
execute if data storage runes: item run scoreboard players operation #sword runes = #has runes
execute if score #sword runes matches 0 if items block ~ ~ ~ container.10 * run function runes:table/eject {slot:10}

# Weapons get a number, to notice when one is swapped for another
execute if score #sword runes matches 1 unless data block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".runes.number run function runes:table/number
scoreboard players set #number runes 0
execute if score #sword runes matches 1 store result score #number runes run data get block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".runes.number
execute store result score #before runes run data get entity @s data.sword
execute unless score #number runes = #before runes run function runes:table/swap
execute if score #sword runes matches 1 run function runes:table/collect

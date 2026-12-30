scoreboard players add #next_number runes 1
execute store result block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".runes.number int 1 run scoreboard players get #next_number runes

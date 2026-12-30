# Slot 26: a wild rune. Slot 17: the button. Slot 8: the new version of it.
execute if items block ~ ~ ~ container.26 * unless items block ~ ~ ~ container.26 *[custom_data~{rune:{id:"wild"}}] run function runes:table/eject {slot:26}
execute if items block ~ ~ ~ container.8 * unless items block ~ ~ ~ container.8 *[custom_data~{fresh:1b}] unless items block ~ ~ ~ container.8 *[custom_data~{table_part:1b}] run function runes:table/eject {slot:8}
scoreboard players set #old runes 0
scoreboard players set #new runes 0
execute if items block ~ ~ ~ container.26 * run scoreboard players set #old runes 1
execute if items block ~ ~ ~ container.8 *[custom_data~{fresh:1b}] run scoreboard players set #new runes 1
execute store result score #had_new runes run data get entity @s data.new
# Taking one of the two makes the other one disappear
execute if score #had_new runes matches 1 if score #old runes matches 1 if score #new runes matches 0 run item replace block ~ ~ ~ container.26 with minecraft:air
execute if score #had_new runes matches 1 if score #old runes matches 1 if score #new runes matches 0 run scoreboard players set #old runes 0
execute if score #had_new runes matches 1 if score #old runes matches 0 if score #new runes matches 0 unless items block ~ ~ ~ container.26 * run function runes:table/both_gone
execute if score #had_new runes matches 1 if score #old runes matches 0 if score #new runes matches 1 run item replace block ~ ~ ~ container.8 with minecraft:air
execute if score #old runes matches 0 run scoreboard players set #new runes 0
execute if score #old runes matches 1 run item modify block ~ ~ ~ container.26 $IN_WILD_SLOT
# The button was taken: that is a click
execute if entity @s[tag=runes.button] unless items block ~ ~ ~ container.17 *[custom_data~{table_part:1b}] run function runes:table/click
execute if items block ~ ~ ~ container.17 * unless items block ~ ~ ~ container.17 *[custom_data~{table_part:1b}] run function runes:table/eject {slot:17}
execute store result entity @s data.new int 1 run scoreboard players get #new runes
tag @s remove runes.button
execute if score #old runes matches 1 run tag @s add runes.button
execute if entity @s[tag=runes.button] run item replace block ~ ~ ~ container.17 with $BUTTON
execute if entity @s[tag=!runes.button] run item replace block ~ ~ ~ container.17 with $FILLER
function runes:table/free

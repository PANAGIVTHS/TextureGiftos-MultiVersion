# One slot: only runes, and each kind only once
$execute unless items block ~ ~ ~ container.$(slot) * run return 0
$execute if items block ~ ~ ~ container.$(slot) *[custom_data~{table_part:1b}] run return run item replace block ~ ~ ~ container.$(slot) with minecraft:air
$data modify storage runes: one set from block ~ ~ ~ Items[{Slot:$(slot)b}]
execute unless data storage runes: one.components."minecraft:custom_data".rune.id run scoreboard players set #bad runes 1
execute if data storage runes: one.components."minecraft:custom_data".rune.id run function runes:table/twice with storage runes: one.components."minecraft:custom_data".rune
$execute if score #bad runes matches 1 run return run function runes:table/eject {slot:$(slot)}
# Only one of a stack stays
execute store result score #count runes run data get storage runes: one.count
$execute if score #count runes matches 2.. run function runes:table/extra {slot:$(slot)}
$item modify block ~ ~ ~ container.$(slot) $SOCKETED
$data modify storage runes: list append from block ~ ~ ~ Items[{Slot:$(slot)b}]
$SUM_ADD

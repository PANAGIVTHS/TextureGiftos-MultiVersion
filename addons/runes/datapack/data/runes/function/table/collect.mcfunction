# Read the 8 slots, and write the runes and their sums into the sword
data modify storage runes: list set value []
$SUM_START
$READ_SOCKETS
data modify block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".runes.list set from storage runes: list
$SUM_SAVE
data modify block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".runes.sum set from storage runes: sum
data modify storage runes: item set from block ~ ~ ~ Items[{Slot:10b}]
function runes:find
function runes:stats
execute if data storage runes: sword.tenryu run function runes:table/write_tenryu with storage runes: show
execute unless data storage runes: sword.tenryu run function runes:table/write_item with storage runes: show
execute unless data storage runes: sword.tenryu unless data storage runes: item.components."minecraft:lore" run function runes:table/write_lore with storage runes: show
execute unless data storage runes: sword.tenryu if data storage runes: sword.runes_lore run function runes:table/write_lore with storage runes: show
function #runes:stats {where:"block ~ ~ ~ container.10"}
# The sheet under the weapon shows all its stats
function runes:table/write_info with storage runes: show
# A rune that was taken out now belongs to the player
execute as @a[distance=..12] if items entity @s container.* *[custom_data~{socketed:1b,wild_slot:0b}] run function runes:table/own
execute as @a[distance=..12] if items entity @s player.cursor *[custom_data~{socketed:1b,wild_slot:0b}] run item modify entity @s player.cursor $FREE
execute as @e[type=minecraft:item,distance=..12] if items entity @s contents *[custom_data~{socketed:1b,wild_slot:0b}] run item modify entity @s contents $FREE

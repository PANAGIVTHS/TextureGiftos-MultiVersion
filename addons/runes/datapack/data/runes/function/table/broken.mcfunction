# The sword and wild runes are on the ground; what belonged to the table goes away
execute as @e[type=minecraft:item,distance=..3] if items entity @s contents *[custom_data~{table_part:1b}] run kill @s
execute as @e[type=minecraft:item,distance=..3] if items entity @s contents *[custom_data~{fresh:1b}] run kill @s
function runes:table/free
execute as @e[type=minecraft:item,distance=..3] if items entity @s contents minecraft:barrel[custom_name] run kill @s
execute as @e[type=minecraft:item,distance=..3] if items entity @s contents minecraft:barrel[custom_data~{rune_table:1b}] run kill @s
loot spawn ~ ~ ~ loot runes:table
kill @s

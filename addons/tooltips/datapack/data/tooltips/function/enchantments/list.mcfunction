# Two next to each other where they fit
data modify storage tooltips: one.rows set value []
data modify storage tooltips: one.old_rows set from storage tooltips: todo[0].components."minecraft:custom_data".tooltips.rows
data modify storage tooltips: one.line set from storage tooltips: todo[0].components."minecraft:custom_data".tooltips.line
data modify storage tooltips: one.color set from storage tooltips: todo[0].components."minecraft:custom_data".tooltips.color
data remove storage tooltips: left
$ENCHANTMENTS
execute if data storage tooltips: left run function tooltips:enchantments/alone
execute unless data storage tooltips: one.rows[0] run data modify storage tooltips: one.rows append value $EMPTY_LINE
execute store result storage tooltips: one.new_rows int 1 run data get storage tooltips: one.rows
execute store result storage tooltips: one.slot int 1 run data get storage tooltips: todo[0].Slot
execute if data storage tooltips: todo[0].offhand run return run function tooltips:enchantments/write_offhand with storage tooltips: one
function tooltips:enchantments/write with storage tooltips: one

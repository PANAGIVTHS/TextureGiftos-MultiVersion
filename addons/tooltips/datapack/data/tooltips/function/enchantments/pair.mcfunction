data modify storage tooltips: left.name_b set from storage tooltips: this.name
data modify storage tooltips: left.level_b set from storage tooltips: this.level
data modify storage tooltips: left.color_b set from storage tooltips: this.color
scoreboard players operation #left tooltips = #both tooltips
function tooltips:enchantments/centre
function tooltips:enchantments/pair_row with storage tooltips: left
data remove storage tooltips: left

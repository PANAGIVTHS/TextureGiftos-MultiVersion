# Runs as a player: base stats of the item in the main hand
data remove storage runes: item
data modify storage runes: item set from entity @s SelectedItem
function runes:find

# Runs as a player: put the right damage, speed and text on the sword in the main hand
data remove storage runes: sword
data modify storage runes: sword set from entity @s SelectedItem.components."minecraft:custom_data"
function runes:stats
function runes:refresh_item with storage runes: show

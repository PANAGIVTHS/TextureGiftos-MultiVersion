# Runs as a player: put the right damage, speed and text on the item in the main hand
function runes:held
execute if score #has runes matches 0 run return 0
function runes:stats
execute if data storage runes: sword.tenryu run return run function runes:refresh_tenryu with storage runes: show
function runes:refresh_item with storage runes: show
execute unless data storage runes: item.components."minecraft:lore" run function runes:refresh_lore with storage runes: show
execute if data storage runes: sword.runes_lore unless data storage runes: sword.tooltips.weapon run function runes:refresh_lore with storage runes: show
# Other addons can show the stats in their own tooltip
function #runes:stats {where:"entity @s weapon.mainhand"}

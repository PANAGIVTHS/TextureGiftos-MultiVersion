# Show all stats of the item in your hand, with its runes
function runes:held
execute if score #has runes matches 0 run return run tellraw @s {"text":"This item has no stats.","color":"red"}
function runes:stats
function runes:admin/show with storage runes: show

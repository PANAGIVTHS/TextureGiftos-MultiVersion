# Writes the real stats of the item in `runes: sword` into its tooltip. Runs after the runes addon
# worked them out. `where` is the slot, such as "entity @s weapon.mainhand".
execute unless data storage runes: sword.dragonslayer_tooltip run return 0
data modify storage dragonslayer: stats set value {decimal:""}
$data modify storage dragonslayer: stats.where set value "$(where)"
data modify storage dragonslayer: stats.whole set from storage runes: show.whole
$DECIMALS
data modify storage dragonslayer: stats.crit set from storage runes: show.crit_chance_shown
data modify storage dragonslayer: stats.speed set from storage runes: show.rate_shown_shown
data modify storage dragonslayer: stats.speed_tenth set from storage runes: show.rate_shown_shown_tenth
execute store result score #crit dragonslayer run data get storage dragonslayer: stats.crit
$LENGTHS
function dragonslayer:write_stats with storage dragonslayer: stats

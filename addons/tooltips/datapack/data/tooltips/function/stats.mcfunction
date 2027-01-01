# Writes the real stats of the item in `runes: sword` into its tooltip. Runs after the runes addon
# worked them out. `where` is the slot, such as "entity @s weapon.mainhand".
execute unless data storage runes: sword.tooltips.label run return 0
data modify storage tooltips: stats set value {decimal:""}
$data modify storage tooltips: stats.where set value "$(where)"
data modify storage tooltips: stats.label set from storage runes: sword.tooltips.label
data modify storage tooltips: stats.whole set from storage runes: show.whole
$DECIMALS
data modify storage tooltips: stats.crit set from storage runes: show.crit_chance_shown
data modify storage tooltips: stats.speed set from storage runes: show.rate_shown_shown
data modify storage tooltips: stats.speed_tenth set from storage runes: show.rate_shown_shown_tenth
execute store result score #crit tooltips run data get storage tooltips: stats.crit
$LENGTHS
function tooltips:write_stats with storage tooltips: stats

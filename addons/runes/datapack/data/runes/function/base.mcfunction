# Change a base stat of a weapon for the whole server, for example:
# /function runes:base {weapon:"tenryu_drawn",stat:"damage",value:12}
# /function runes:base {weapon:"minecraft:netherite_sword",stat:"crit_chance",value:25}
data modify storage runes: input set value {}
$data modify storage runes: input merge value {weapon:"$(weapon)",stat:"$(stat)",value:$(value)}
$execute unless data storage runes: units.$(stat) run return run function runes:admin/wrong_stat
$data modify storage runes: input.unit set from storage runes: units.$(stat)
function runes:admin/set with storage runes: input
function runes:admin/apply
$tellraw @s "$(weapon): $(stat) is now $(value)."

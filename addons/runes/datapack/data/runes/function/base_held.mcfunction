# Change a base stat of only the item in your hand, whatever it is:
# /function runes:base_held {stat:"damage",value:20}
data modify storage runes: input set value {}
$data modify storage runes: input merge value {stat:"$(stat)",value:$(value)}
$execute unless data storage runes: units.$(stat) run return run function runes:admin/wrong_stat
execute unless items entity @s weapon.mainhand * run return run tellraw @s {"text":"Hold an item in your main hand.","color":"red"}
$data modify storage runes: input.unit set from storage runes: units.$(stat)
function runes:admin/set_held with storage runes: input
function runes:refresh
$tellraw @s "This item: $(stat) is now $(value)."

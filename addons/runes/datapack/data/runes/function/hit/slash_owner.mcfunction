function runes:hit/owner
data modify storage runes: sword set value {tenryu:"drawn"}
execute if items entity @s weapon.mainhand *[custom_data~{tenryu_sword:1b}] run data modify storage runes: sword set from entity @s SelectedItem.components."minecraft:custom_data"
function runes:stats

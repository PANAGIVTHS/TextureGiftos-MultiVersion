# From the item in `runes: item` to its base stats in `runes: base`. #has is 1 if it has any.
# An item can have stats because of (the last one counts most):
#   its type, such as minecraft:netherite_sword
#   its custom data {weapon:"name"}, for weapons of other addons
#   its custom data {stats:{...}}, only for this one item
data remove storage runes: base
data modify storage runes: sword set value {}
data modify storage runes: sword set from storage runes: item.components."minecraft:custom_data"
data modify storage runes: find set value {key:"none",state:"none"}
data modify storage runes: find.key set from storage runes: item.id
data modify storage runes: find.key set from storage runes: sword.weapon
data modify storage runes: find.state set from storage runes: sword.tenryu
execute if data storage runes: sword.tenryu run function runes:find_tenryu with storage runes: find
function runes:find_base with storage runes: find
execute if data storage runes: sword.stats unless data storage runes: base run data modify storage runes: base set from storage runes: any_other_item
execute if data storage runes: sword.stats run data modify storage runes: base merge from storage runes: sword.stats
scoreboard players set #has runes 0
execute if data storage runes: base run scoreboard players set #has runes 1

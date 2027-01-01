# The first item in `todo`
data modify storage tooltips: one set value {enchantments:{}}
data modify storage tooltips: one.enchantments set from storage tooltips: todo[0].components."minecraft:enchantments"
data modify storage tooltips: before set from storage tooltips: one.enchantments
# Setting a value fails when it is the same already
execute store success score #changed tooltips run data modify storage tooltips: before set from storage tooltips: todo[0].components."minecraft:custom_data".tooltips.enchantments[0]
execute if score #changed tooltips matches 1 run function tooltips:enchantments/list
data remove storage tooltips: todo[0]
execute if data storage tooltips: todo[0] run function tooltips:enchantments/next

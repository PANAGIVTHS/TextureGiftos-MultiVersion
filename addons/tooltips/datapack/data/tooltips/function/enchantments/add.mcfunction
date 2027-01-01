# One more enchantment. `left` is one that still has room next to it
$data modify storage tooltips: this set value {name:"$(name)",level:"",level_width:0}
data modify storage tooltips: this.color set from storage tooltips: one.color
$data modify storage tooltips: this merge value $(more)
$execute store result score #level tooltips run data get storage tooltips: one.enchantments."$(id)"
execute store result storage tooltips: this.number int 1 run scoreboard players get #level tooltips
# Minecraft leaves out the I of enchantments that only have one level
$scoreboard players set #single tooltips $(single)
execute unless score #single tooltips matches 1 if score #level tooltips matches 1 run function tooltips:enchantments/level with storage tooltips: this
execute if score #level tooltips matches 2.. run function tooltips:enchantments/level with storage tooltips: this
$scoreboard players set #width tooltips $(width)
execute store result score #part tooltips run data get storage tooltips: this.level_width
scoreboard players operation #width tooltips += #part tooltips
execute unless data storage tooltips: left run return run function tooltips:enchantments/keep
scoreboard players operation #both tooltips = #left tooltips
scoreboard players operation #both tooltips += #width tooltips
scoreboard players add #both tooltips $GAP
execute if score #both tooltips matches ..$PAIR_MAX run return run function tooltips:enchantments/pair
function tooltips:enchantments/alone
function tooltips:enchantments/keep

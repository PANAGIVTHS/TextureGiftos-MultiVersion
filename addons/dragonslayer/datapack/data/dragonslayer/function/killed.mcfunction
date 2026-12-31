# Runs as a player who killed one of the four. It only counts for the sword that did it, once.
execute unless items entity @s weapon.mainhand *[custom_data~{dragonslayer:{}}] run return 0
$execute if items entity @s weapon.mainhand *[custom_data~{dragonslayer:{$(id):1b}}] run return 0
$item modify entity @s weapon.mainhand $REMEMBER
function dragonslayer:upgrade
$tellraw @s {"text":"Your Dragonslayer killed: $(name). It is stronger now.","color":"#F2DFB0"}
execute at @s run playsound minecraft:block.anvil.use player @a ~ ~ ~ 1 0.5
execute at @s run playsound minecraft:item.trident.thunder player @a ~ ~ ~ 0.6 0.7

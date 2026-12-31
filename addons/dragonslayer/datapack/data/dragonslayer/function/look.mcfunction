# How the wide cut looks, for the whole server: /function dragonslayer:look {name:"ink"}
$execute unless data storage dragonslayer: looks.$(name) run return run tellraw @s {"text":"Looks are: $LOOK_NAMES","color":"red"}
$data modify storage dragonslayer: chosen_look set value "$(name)"
data modify storage dragonslayer: look.name set from storage dragonslayer: chosen_look
$tellraw @s "The Dragonslayer's cut now looks like: $(name)."

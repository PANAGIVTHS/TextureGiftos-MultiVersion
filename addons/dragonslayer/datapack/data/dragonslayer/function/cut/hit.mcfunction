# Never the player's pets
execute on owner if entity @s[tag=runes.me] run return 0
function runes:hit/share
function dragonslayer:cut/damage with storage runes: hit
execute if score #enchanted dragonslayer matches 1.. if score #hurt dragonslayer matches 1 run function dragonslayer:cut/enchant
function runes:effect/roll
function runes:hit/time

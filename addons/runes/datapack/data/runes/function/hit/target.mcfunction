# Runs as the mob that was hit
function runes:hit/roll
# The crit level for the damage number, if that addon is there. Also 0: with stats, only they decide.
scoreboard players operation @s damage_numbers.crits = #level runes
scoreboard players operation #extra runes = #hit runes
scoreboard players operation #extra runes -= #damage runes
execute store result storage runes: hit.amount double 0.01 run scoreboard players get #extra runes
execute if score #level runes matches 1.. run function runes:hit/crit with storage runes: hit
function runes:effect/roll
function runes:hit/time

# For other addons, inside #runes:hit. Runs as another mob that the same swing reaches: how hard it
# is hit, in `runes: hit.amount`. #percent is its share of what the first mob got.
function runes:hit/roll
scoreboard players operation #hit runes *= #percent runes
scoreboard players operation #hit runes /= #100 runes
scoreboard players operation #hit runes *= #charge runes
scoreboard players operation #hit runes /= #100 runes
scoreboard players operation @s damage_numbers.crits = #level runes
execute store result storage runes: hit.amount double 0.01 run scoreboard players get #hit runes

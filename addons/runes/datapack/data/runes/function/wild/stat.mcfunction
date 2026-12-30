function runes:wild/pick
execute store result score #value runes run function runes:wild/value with storage runes: stat
execute if score #bad runes matches 1 run scoreboard players operation #value runes *= #with_bad runes
execute if score #bad runes matches 1 run scoreboard players operation #value runes /= #100 runes
execute store result storage runes: stat.value int 1 run scoreboard players get #value runes
function runes:wild/add with storage runes: stat

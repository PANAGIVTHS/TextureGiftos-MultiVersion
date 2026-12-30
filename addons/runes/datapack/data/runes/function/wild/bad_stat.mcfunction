# Half as strong as a good one
function runes:wild/pick
execute store result score #value runes run function runes:wild/value with storage runes: stat
scoreboard players operation #value runes /= #2 runes
execute store result storage runes: stat.value int 1 run scoreboard players get #value runes
function runes:wild/add_bad with storage runes: stat

# Take one stat out of the pool
execute store result score #part runes run data get storage runes: pool
execute store result score #roll runes run random value 0..59
execute store result storage runes: roll.i int 1 run scoreboard players operation #roll runes %= #part runes
function runes:wild/take with storage runes: roll

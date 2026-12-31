$execute store result score #value runes run data get storage runes: input.value $(unit)
scoreboard players add #value runes 5
scoreboard players operation #value runes /= #10 runes
execute store result storage runes: input.value int 1 run scoreboard players get #value runes
function runes:admin/write_held with storage runes: input

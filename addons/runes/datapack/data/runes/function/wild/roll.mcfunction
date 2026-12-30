# Fill `runes: wild` with 2 or 3 good stats, maybe a bad one, and a name
data modify storage runes: wild set value {rune:{id:"wild"},lore:[""]}
data modify storage runes: pool set from storage runes: stats
execute store result score #good runes run random value 2..3
execute store result score #roll runes run random value 1..100
scoreboard players set #bad runes 0
execute if score #roll runes matches ..$BAD_CHANCE run scoreboard players set #bad runes 1
function runes:wild/stat
function runes:wild/stat
execute if score #good runes matches 3 run function runes:wild/stat
execute if score #bad runes matches 1 run function runes:wild/bad_stat
execute store result storage runes: roll.a int 1 run random value 0..$NAMES_A
execute store result storage runes: roll.b int 1 run random value 0..$NAMES_B
function runes:wild/name with storage runes: roll

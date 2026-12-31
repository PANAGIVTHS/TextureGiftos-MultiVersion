# Rounded, because 2.3 x 100 is a little less than 230 for the game
$execute store result score #value runes run data get storage runes: input.value $(unit)
scoreboard players add #value runes 5
scoreboard players operation #value runes /= #10 runes
$execute unless data storage runes: bases."$(weapon)" run data modify storage runes: changed."$(weapon)" set from storage runes: any_other_item
$execute store result storage runes: changed."$(weapon)".$(stat) int 1 run scoreboard players get #value runes

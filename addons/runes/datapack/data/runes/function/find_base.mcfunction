$data modify storage runes: base set from storage runes: bases."$(key)"
scoreboard players set #changed_base runes 0
$execute if data storage runes: changed."$(key)" run scoreboard players set #changed_base runes 1

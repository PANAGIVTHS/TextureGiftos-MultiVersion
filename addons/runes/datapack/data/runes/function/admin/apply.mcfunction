# Normal base stats plus what admins changed. A new number tells all items to update themselves.
data modify storage runes: bases set from storage runes: normal
data modify storage runes: bases merge from storage runes: changed
data modify storage runes: jump_crit_chance set value $JUMP
data modify storage runes: jump_crit_chance set from storage runes: changed_jump
execute store success score #changed runes run data modify storage runes: last_bases set from storage runes: bases
execute if score #changed runes matches 1 run scoreboard players add #rev runes 1
execute unless score #rev runes matches 1.. run scoreboard players set #rev runes 1

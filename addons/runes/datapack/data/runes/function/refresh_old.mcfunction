# Once per second: base stats may have changed since this item got its numbers. Items without
# runes or own stats stay untouched as long as nobody changed their type.
function runes:held
execute if score #has runes matches 0 run return 0
execute if score #changed_base runes matches 0 unless data storage runes: sword.tenryu unless data storage runes: sword.runes unless data storage runes: sword.stats unless data storage runes: sword.runes_rev run return 0
scoreboard players set #item_rev runes 0
execute store result score #item_rev runes run data get storage runes: sword.runes_rev
execute unless score #item_rev runes = #rev runes run function runes:refresh

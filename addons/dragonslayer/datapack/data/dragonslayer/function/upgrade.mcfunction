# Level, stats and text that belong to what the held sword has killed
scoreboard players set #level dragonslayer 0
data modify storage dragonslayer: show.lore set value $LORE
$COUNT_KILLS
execute if score #level dragonslayer matches $LAST_LEVEL run data modify storage dragonslayer: show.lore set value $FINISHED_LORE
$KILL_LINES
execute store result storage dragonslayer: show.level int 1 run scoreboard players get #level dragonslayer
function dragonslayer:write with storage dragonslayer: show
function runes:refresh

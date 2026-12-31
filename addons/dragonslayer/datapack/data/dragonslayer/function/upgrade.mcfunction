# Level, stats and tooltip that belong to what the held sword has killed
scoreboard players set #level dragonslayer 0
$COUNT_KILLS
$LORE
$BOSS_LINES
execute store result storage dragonslayer: show.level int 1 run scoreboard players get #level dragonslayer
execute if items entity @s weapon.mainhand *[custom_name=$OLD_NAME] run item modify entity @s weapon.mainhand $SET_NAME
function dragonslayer:write with storage dragonslayer: show
function runes:refresh

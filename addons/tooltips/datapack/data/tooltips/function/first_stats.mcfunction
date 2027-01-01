item modify entity @s weapon.mainhand $STATS_SHOWN
execute unless data storage runes: normal run return 0
function #tooltips:work_out_stats
execute if score #has runes matches 1 run function tooltips:stats {where:"entity @s weapon.mainhand"}

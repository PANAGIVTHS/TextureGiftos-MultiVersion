# Turn #part of #max into a length from 0 to 48. Only a dead mob has an empty bar.
scoreboard players operation #part health_bars *= #48 health_bars
scoreboard players operation #part health_bars /= #max health_bars
execute if score #part health_bars matches 49.. run scoreboard players set #part health_bars 48
execute if score #part health_bars matches ..0 if score #health health_bars matches 1.. run scoreboard players set #part health_bars 1

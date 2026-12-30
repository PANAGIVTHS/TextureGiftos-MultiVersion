# Put the bar together from three pieces: red, white and dark
execute store result storage health_bars: length.red int 1 run scoreboard players get #red health_bars
scoreboard players operation #part health_bars = #white health_bars
scoreboard players operation #part health_bars -= #red health_bars
execute store result storage health_bars: length.white int 1 run scoreboard players get #part health_bars
scoreboard players operation #part health_bars = #48 health_bars
scoreboard players operation #part health_bars -= #white health_bars
execute store result storage health_bars: length.dark int 1 run scoreboard players get #part health_bars
function health_bars:pick with storage health_bars: length
function health_bars:write with storage health_bars: picked

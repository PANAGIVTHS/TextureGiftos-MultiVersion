scoreboard players operation #gap health_bars = @s health_bars.white
scoreboard players operation #gap health_bars -= @s health_bars.red
scoreboard players operation #gap health_bars /= #4 health_bars
scoreboard players add #gap health_bars 1
scoreboard players operation @s health_bars.white -= #gap health_bars

# Runs as the bar, at the place where it belongs
scoreboard players set #found health_bars 1
scoreboard players operation @s health_bars.seen = #now health_bars
tp @s ~ ~ ~
execute if score #draw health_bars matches 1 run function health_bars:draw
scoreboard players operation @s health_bars.red = #red health_bars
# Fade out when nothing happens, and come back if the mob is hurt again
execute if score #time health_bars matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:0,text_opacity:-1b}
execute if score #time health_bars matches $FADE run data merge entity @s {start_interpolation:0,interpolation_duration:8,text_opacity:26b}
execute if score #time health_bars matches $END.. run kill @s

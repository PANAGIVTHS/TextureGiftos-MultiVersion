# Its mob died, or it was hidden: then the bar is gone at once
scoreboard players operation #id health_bars = @s health_bars.id
scoreboard players set #found health_bars 0
execute at @s as @e[type=!#health_bars:hidden,tag=health_bars.hidden,distance=..32] if score @s health_bars.id = #id health_bars run scoreboard players set #found health_bars 1
execute if score #found health_bars matches 1 run return run kill @s
function health_bars:empty

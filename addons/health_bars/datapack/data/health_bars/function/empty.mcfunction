# The mob died: all that was left turns white and runs out
scoreboard players add @s health_bars.time 1
execute if score @s health_bars.time matches 1 run scoreboard players operation @s health_bars.white = @s health_bars.red
scoreboard players set @s health_bars.red 0
execute if score @s health_bars.time matches 4.. run function health_bars:shrink
execute if score @s health_bars.white matches ..-1 run scoreboard players set @s health_bars.white 0
execute if score @s health_bars.time matches 14.. run return run kill @s
scoreboard players set #red health_bars 0
scoreboard players operation #white health_bars = @s health_bars.white
function health_bars:draw

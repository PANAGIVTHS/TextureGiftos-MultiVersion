# Every tick, for each mob that has a bar
execute store result score #health health_bars run data get entity @s Health 10
execute store result score #max health_bars run attribute @s minecraft:max_health get 10
scoreboard players add @s health_bars.time 1
execute if score #health health_bars < @s health_bars.health run scoreboard players set @s health_bars.time 0
scoreboard players operation @s health_bars.health = #health health_bars

scoreboard players operation #old_red health_bars = @s health_bars.red
scoreboard players operation #old_white health_bars = @s health_bars.white
scoreboard players operation #part health_bars = #health health_bars
function health_bars:length
scoreboard players operation @s health_bars.red = #part health_bars
# The white part waits a moment, then shrinks
execute if score @s health_bars.time matches 8.. run function health_bars:shrink
execute if score @s health_bars.white < @s health_bars.red run scoreboard players operation @s health_bars.white = @s health_bars.red

scoreboard players set #draw health_bars 1
execute if score #old_red health_bars = @s health_bars.red if score #old_white health_bars = @s health_bars.white run scoreboard players set #draw health_bars 0
scoreboard players operation #red health_bars = @s health_bars.red
scoreboard players operation #white health_bars = @s health_bars.white
scoreboard players operation #time health_bars = @s health_bars.time
scoreboard players operation #id health_bars = @s health_bars.id
scoreboard players set #found health_bars 0
execute anchored eyes positioned ^ ^ ^ positioned ~ ~$ABOVE ~ as @e[type=minecraft:text_display,tag=health_bars.bar,distance=..2] if score @s health_bars.id = #id health_bars run function health_bars:bar
# Look further away only if the mob moved very fast
execute if score #found health_bars matches 0 anchored eyes positioned ^ ^ ^ positioned ~ ~$ABOVE ~ as @e[type=minecraft:text_display,tag=health_bars.bar,distance=..32] if score @s health_bars.id = #id health_bars run function health_bars:bar
execute if score #found health_bars matches 0 run tag @s remove health_bars.shown
execute if score #time health_bars matches $END.. run tag @s remove health_bars.shown

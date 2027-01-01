# Runs as each mob near a player who just hit something: is it the one?
scoreboard players set #mine health_bars 0
execute on attacker if entity @s[tag=health_bars.hit] run scoreboard players set #mine health_bars 1
execute if score #mine health_bars matches 0 run return 0
execute store result score #health health_bars run data get entity @s Health 10
execute store result score #max health_bars run attribute @s minecraft:max_health get 10
execute if score #health health_bars >= #max health_bars run return 0

execute if score #shown health_bars matches $MOST.. run return 0
scoreboard players add #shown health_bars 1

# The white part starts at the health before the hit
execute unless score @s health_bars.health matches 0.. run scoreboard players operation @s health_bars.health = #max health_bars
scoreboard players operation #part health_bars = @s health_bars.health
function health_bars:length
scoreboard players operation @s health_bars.white = #part health_bars
scoreboard players set @s health_bars.red -1
scoreboard players set @s health_bars.time 0
tag @s add health_bars.shown
scoreboard players add #next health_bars 1
scoreboard players operation @s health_bars.id = #next health_bars
execute if score @s health_bars.height matches 1.. store result storage health_bars: place.y double 0.01 run scoreboard players get @s health_bars.height
execute if score @s health_bars.height matches 1.. at @s run return run function health_bars:new_at with storage health_bars: place
execute at @s anchored eyes positioned ^ ^ ^ positioned ~ ~$ABOVE ~ summon minecraft:text_display run function health_bars:new_bar

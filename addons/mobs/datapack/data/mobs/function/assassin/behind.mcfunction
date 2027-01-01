# Right behind them, if there is room
tag @s add mobs.new_mob
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run tag @s add mobs.new_mob
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..32] rotated ~ 0 positioned ^ ^ ^-1.7 if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run tp @e[tag=mobs.new_mob] ~ ~ ~ ~ 0
tag @e[tag=mobs.new_mob] remove mobs.new_mob

scoreboard players set @s health_bars.height 430
execute if score #low mobs.low matches 1 run scoreboard players set @s health_bars.height 260
execute if score #low mobs.low matches 2 run scoreboard players set @s health_bars.height 140
scoreboard players operation @s damage_numbers.height = @s health_bars.height
# Crawling takes longer, and through a gap it has to pull itself
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run function mobs:hollow/slow

# A shovel of earth into your eyes
swing @s mainhand
playsound minecraft:block.gravel.break hostile @a ~ ~ ~ 1 0.9
execute facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..8] eyes run particle minecraft:block{block_state:"minecraft:coarse_dirt"} ^ ^1.4 ^1.5 0.3 0.3 0.3 0.1 50
execute if entity @p[gamemode=!creative,gamemode=!spectator,distance=..5] run effect give @p[gamemode=!creative,gamemode=!spectator,distance=..5] blindness 2 0 true

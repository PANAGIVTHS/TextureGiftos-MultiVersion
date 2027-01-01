# As a player behind a raised shield, each tick. Remembers when it went up. Whoever keeps flicking it does not get a new try each time
advancement revoke @s only mobs:shield
execute store result score #t mobs.x run time query gametime
scoreboard players operation #gap mobs.x = #t mobs.x
scoreboard players operation #gap mobs.x -= @s mobs.held
execute unless score #gap mobs.x matches 0..10 run scoreboard players operation @s mobs.raised = #t mobs.x
scoreboard players operation @s mobs.held = #t mobs.x

tag @s add mobs.image
tag @s add mobs.natural
attribute @s max_health base set 1
scoreboard players set @s mobs.state 200
function phantom:api/drops {carried:0.0,loot:[]}
function mobs:maiden/look_up
particle minecraft:white_smoke ~ ~1 ~ 0.3 0.7 0.3 0.02 30

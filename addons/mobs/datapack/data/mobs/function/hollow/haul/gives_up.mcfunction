# It lost them. It climbs out, and goes back to where it came from
function mobs:hollow/haul/let_go
scoreboard players set @s mobs.cools 20
scoreboard players set @s mobs.hides 0
scoreboard players set @s mobs.state 400
kill @e[type=marker,tag=mobs.went]

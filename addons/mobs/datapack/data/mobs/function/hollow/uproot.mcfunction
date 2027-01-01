# Somebody is there. From now on it follows them, and comes a little closer each time
tag @s add mobs.stalking
tag @s remove mobs.locked
tag @s remove mobs.curious
scoreboard players set @s mobs.rest 0
scoreboard players set @s mobs.glance 0
scoreboard players set @s mobs.near 18
execute if entity @s[tag=mobs.angry] run scoreboard players set @s mobs.full 0

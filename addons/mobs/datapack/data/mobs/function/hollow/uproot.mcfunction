# Somebody is there. From now on it follows them, and comes a little closer each time
tag @s add mobs.stalking
tag @s remove mobs.locked
tag @s remove mobs.curious
tag @s remove mobs.homing
tag @s remove mobs.homesick
tag @s remove mobs.baits
scoreboard players set @s mobs.rest 0
scoreboard players set @s mobs.slips 0
scoreboard players set @s mobs.glance 0
scoreboard players set @s mobs.near 18
execute if entity @s[tag=mobs.angry] run scoreboard players set @s mobs.full 0
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id at @s run function mobs:hollow/pace

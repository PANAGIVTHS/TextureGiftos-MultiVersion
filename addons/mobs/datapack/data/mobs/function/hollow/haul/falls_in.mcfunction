# The rest of the ceiling comes down, and it with it
execute at @n[type=marker,tag=mobs.hole] run function mobs:hollow/haul/room
execute at @n[type=marker,tag=mobs.hole] positioned ~ ~-1 ~ run function mobs:hollow/haul/floor
execute at @n[type=marker,tag=mobs.hole] positioned ~ ~-2 ~ run function mobs:hollow/haul/dig_out
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.6 1.4
function mobs:hollow/haul/over
scoreboard players set @s mobs.cools 12
scoreboard players set @s mobs.state 0
kill @e[type=marker,tag=mobs.went]

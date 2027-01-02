# One layer down. Stone takes three times as long
scoreboard players set @s mobs.beat 0
scoreboard players add @s mobs.stroke 1
execute at @n[type=marker,tag=mobs.hole] if block ~ ~-1 ~ #minecraft:mineable/pickaxe unless score @s mobs.stroke matches 3.. run return 0
scoreboard players set @s mobs.stroke 0
scoreboard players add @s mobs.dug 1
# They are out again, or it is too deep, or this is too hard
function mobs:hollow/haul/deep
execute if score #deep mobs.x matches -99..-3 run return run function mobs:hollow/haul/let_go
execute if score @s mobs.dug matches $HOLLOW_DIGS.. run return run function mobs:hollow/haul/gives_up
execute at @n[type=marker,tag=mobs.hole] if block ~ ~-1 ~ #mobs:holds run return run function mobs:hollow/haul/gives_up
execute at @n[type=marker,tag=mobs.hole] if block ~ ~-1 ~ minecraft:lava run return run function mobs:hollow/haul/gives_up
# Right above them, or above a cave
execute at @n[type=marker,tag=mobs.hole] if block ~ ~-2 ~ #mobs:open run return run function mobs:hollow/haul/hollow_below
execute if score #deep mobs.x matches ..3 run return run function mobs:hollow/haul/hollow_below
execute at @n[type=marker,tag=mobs.hole] run function mobs:hollow/haul/towards
execute at @n[type=marker,tag=mobs.hole] run function mobs:hollow/haul/room
execute at @n[type=marker,tag=mobs.hole] positioned ~ ~-1 ~ run function mobs:hollow/haul/floor
scoreboard players set @s mobs.haul 7

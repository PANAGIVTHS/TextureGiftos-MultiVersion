execute at @n[type=marker,tag=mobs.door,distance=..8] run function mobs:hollow/break_at
kill @e[type=marker,tag=mobs.door,distance=..8]
tag @s remove mobs.bashing
tag @s remove mobs.no_way
scoreboard players set @s mobs.wait 0
function mobs:hollow/thaw

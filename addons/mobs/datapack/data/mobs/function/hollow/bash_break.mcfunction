execute at @n[type=marker,tag=mobs.door,distance=..8] run function mobs:hollow/break_at
scoreboard players set #hole mobs.x 0
execute as @n[type=marker,tag=mobs.door,distance=..8] at @s unless block ~ ~2 ~ #mobs:open run scoreboard players set #hole mobs.x 1
tag @s remove mobs.busy
tag @s remove mobs.bashing
tag @s remove mobs.no_way
scoreboard players set @s mobs.wait 0
function mobs:hollow/thaw
# It does not fit through a door. That does not stop it
execute if score #hole mobs.x matches 1 at @n[type=marker,tag=mobs.door,distance=..8] run function mobs:hollow/climb/door
kill @e[type=marker,tag=mobs.door,distance=..8]

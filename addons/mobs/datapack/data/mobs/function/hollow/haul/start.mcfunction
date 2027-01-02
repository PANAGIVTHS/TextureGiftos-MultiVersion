# As the body, at it. From now on it is where the marker is
kill @e[type=marker,tag=mobs.hole,distance=..12]
summon marker ~ ~ ~ {Tags:["mobs.hole"]}
execute as @n[type=marker,tag=mobs.hole] at @s rotated as @n[type=marker,tag=mobs.base] run rotate @s ~ 0
scoreboard players operation #new mobs.id = @s phantom.id
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..6] if score @s phantom.id = #new mobs.id run function mobs:hollow/stop
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..6] if score @s phantom.id = #new mobs.id run function mobs:hollow/up/driver
tag @s remove mobs.up
tag @s remove mobs.still
tag @s remove mobs.posing
tag @s remove mobs.bashing
tag @s add mobs.climbing
tag @s add mobs.hauls
tag @s add mobs.busy
tag @s add mobs.locked
scoreboard players set @s mobs.beat 0
scoreboard players set @s mobs.knocks 0
scoreboard players set @s mobs.haul 1

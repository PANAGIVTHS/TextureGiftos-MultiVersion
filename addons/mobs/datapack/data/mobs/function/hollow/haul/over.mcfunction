# It goes on by itself
tag @s remove mobs.hauls
tag @s remove mobs.to_top
tag @s remove mobs.wants_up
tag @s remove mobs.wants_down
tag @s remove mobs.locked
scoreboard players set @s mobs.haul 0
kill @e[type=marker,tag=mobs.base]
function mobs:hollow/climb/done
scoreboard players set @s mobs.squeezed 15

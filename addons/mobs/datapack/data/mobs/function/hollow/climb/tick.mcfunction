execute if entity @s[tag=mobs.hauls] run return run function mobs:hollow/haul/tick
# While it is stuck in a window or a door. Seen before it hunts, it stays like that, halfway in
execute if entity @s[tag=mobs.angry] run tag @s remove mobs.still
execute if entity @s[tag=!mobs.angry] run function mobs:hollow/climb/quiet
execute if entity @s[tag=!mobs.busy] run function mobs:hollow/climb/done
# It stays where it holds on to, whatever its legs wanted to do
execute if entity @s[tag=mobs.climbing,tag=!mobs.through] run function mobs:hollow/climb/pin
execute if entity @s[tag=mobs.climbing] rotated as @n[type=marker,tag=mobs.hole] on passengers run rotate @s ~ 0

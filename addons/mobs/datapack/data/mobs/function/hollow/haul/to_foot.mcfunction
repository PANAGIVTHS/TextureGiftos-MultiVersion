execute unless entity @e[type=marker,tag=mobs.base] run return run function mobs:hollow/haul/over
execute as @n[type=marker,tag=mobs.hole] at @s facing entity @n[type=marker,tag=mobs.base] feet rotated as @s run rotate @s ~ 0
execute as @n[type=marker,tag=mobs.hole] at @s unless entity @e[type=marker,tag=mobs.base,distance=..0.3] facing entity @n[type=marker,tag=mobs.base] feet positioned ^ ^ ^0.25 rotated as @s run tp @s ~ ~ ~ ~ 0
execute at @n[type=marker,tag=mobs.hole] unless entity @e[type=marker,tag=mobs.base,distance=..0.3] run return 0
tp @n[type=marker,tag=mobs.hole] @n[type=marker,tag=mobs.base]
kill @e[type=marker,tag=mobs.base]
function mobs:hollow/haul/next

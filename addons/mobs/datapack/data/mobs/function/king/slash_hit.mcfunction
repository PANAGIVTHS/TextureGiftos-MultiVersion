function mobs:rig/strike {ahead:2.3,range:3.1,damage:$KING_SLASH}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.5 ^2.6 run particle minecraft:flame ~ ~ ~ 1.2 0.2 1.2 0.05 30
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.5 ^2.6 run particle minecraft:sweep_attack ~ ~ ~ 1 0.1 1 0 4
execute as @e[tag=mobs.struck,distance=..16] run data modify entity @s[type=!player] Fire set value 60s

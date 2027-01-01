execute rotated as @s rotated ~ 0 run particle minecraft:poof ^ ^0.5 ^1.6 1 0.4 1 0.04 50
execute as @e[type=item_display,tag=mobs.part,distance=..8] if score @s mobs.id = #id mobs.id run kill @s

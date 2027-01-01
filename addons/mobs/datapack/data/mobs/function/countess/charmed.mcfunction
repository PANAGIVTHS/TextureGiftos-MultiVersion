# As whoever she looks at, at them. Turning away from her ends it
scoreboard players remove @s mobs.charmed 1
execute unless entity @e[type=mannequin,tag=mobs.countess,distance=2.5..24] run return run scoreboard players set @s mobs.charmed 0
scoreboard players set #look mobs.x 0
execute at @s anchored eyes facing entity @n[type=mannequin,tag=mobs.countess] eyes rotated ~ 0 positioned ^ ^ ^3 rotated as @s rotated ~ 0 positioned ^ ^ ^-3 if entity @s[distance=..2.6] run scoreboard players set #look mobs.x 1
execute if score #look mobs.x matches 0 run return run scoreboard players set @s mobs.charmed 0
execute facing entity @n[type=mannequin,tag=mobs.countess] feet rotated ~ 0 if block ^ ^0.6 ^0.5 #mobs:open if block ^ ^1.6 ^0.5 #mobs:open run tp @s ^ ^ ^0.22
execute if score #beat4 mobs.time matches 0 run particle minecraft:heart ~ ~2 ~ 0.3 0.1 0.3 0 1
effect give @s slowness 1 2 true

# In a trunk. Is there room behind it, and can it see them from beside it?
execute align xyz positioned ~0.5 ~0.5 ~0.5 positioned ^ ^ ^1.45 run function mobs:hollow/tree/behind
execute unless entity @e[type=marker,tag=mobs.spot] run return 0
scoreboard players set #sight mobs.x 0
execute positioned as @e[type=marker,tag=mobs.spot,limit=1] positioned ^0.9 ^1.5 ^-0.3 as @a[tag=mobs.prey,limit=1] run function mobs:hollow/tree/sight
execute if score #sight mobs.x matches 0 positioned as @e[type=marker,tag=mobs.spot,limit=1] positioned ^-0.9 ^1.5 ^-0.3 as @a[tag=mobs.prey,limit=1] run function mobs:hollow/tree/sight
execute if score #sight mobs.x matches 0 run kill @e[type=marker,tag=mobs.spot]

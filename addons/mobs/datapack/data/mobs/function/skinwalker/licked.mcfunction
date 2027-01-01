# As who the tongue holds, at them
scoreboard players remove @s mobs.licked 1
execute unless entity @e[type=mannequin,tag=mobs.skinwalker,distance=1.9..10] run return run scoreboard players set @s mobs.licked 0
execute facing entity @n[type=mannequin,tag=mobs.skinwalker] feet rotated ~ 0 if block ^ ^0.6 ^0.7 #mobs:open if block ^ ^1.6 ^0.7 #mobs:open run tp @s ^ ^0.03 ^0.55
execute facing entity @n[type=mannequin,tag=mobs.skinwalker] eyes run particle minecraft:dust{color:[0.5,0.12,0.14],scale:1.2} ^ ^1 ^1.2 0.05 0.05 0.5 0 8

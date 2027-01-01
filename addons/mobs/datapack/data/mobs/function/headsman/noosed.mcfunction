# As whoever is on the rope, at them
scoreboard players remove @s mobs.noosed 1
execute unless entity @e[type=mannequin,tag=mobs.headsman,distance=2.5..18] run return run scoreboard players set @s mobs.noosed 0
execute facing entity @n[type=mannequin,tag=mobs.headsman] feet rotated ~ 0 if block ^ ^0.6 ^0.7 #mobs:open if block ^ ^1.6 ^0.7 #mobs:open run tp @s ^ ^0.05 ^0.6
execute facing entity @n[type=mannequin,tag=mobs.headsman] eyes run particle minecraft:crit ^ ^1 ^1 0 0 0 0 2
execute facing entity @n[type=mannequin,tag=mobs.headsman] eyes run particle minecraft:dust{color:[0.55,0.42,0.25],scale:1.1} ^ ^1 ^2 0.05 0.05 0.5 0 8

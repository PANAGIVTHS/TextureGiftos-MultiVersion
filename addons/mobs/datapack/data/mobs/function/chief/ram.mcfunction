# With his whole weight
tag @s add mobs.attacker
execute rotated ~ 0 positioned ^ ^ ^1 as @e[distance=..1.8,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:chief/rammed
tag @s remove mobs.attacker

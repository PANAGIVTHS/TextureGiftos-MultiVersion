# As one of them, at it
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run function mobs:zones/end
execute if entity @s[tag=mobs.zone_hands] run return run function mobs:zones/hands
execute if score #beat4 mobs.time matches 0 if entity @s[tag=mobs.zone_fire] run function mobs:zones/fire
execute if score #beat4 mobs.time matches 0 if entity @s[tag=mobs.zone_pool] run function mobs:zones/pool
execute if score #beat4 mobs.time matches 0 if entity @s[tag=mobs.zone_net] as @n[distance=..0.9,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:zones/net
execute if score #beat8 mobs.time matches 0 if entity @s[tag=mobs.zone_caltrops] as @e[distance=..0.9,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:zones/caltrops

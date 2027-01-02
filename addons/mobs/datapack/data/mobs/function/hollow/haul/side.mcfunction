# Up to three blocks away: the wall on this side
execute if score #chase mobs.x matches 1 positioned ^ ^ ^1 unless entity @e[type=marker,tag=mobs.to_them,distance=..1.35] run return 0
execute if block ^ ^ ^1 #mobs:open unless block ^ ^-1 ^1 #mobs:open if block ^ ^ ^2 #mobs:open unless block ^ ^-1 ^2 #mobs:open unless block ^ ^ ^3 #mobs:open positioned ^ ^ ^2 run return run function mobs:hollow/haul/side_at
execute if block ^ ^ ^1 #mobs:open unless block ^ ^-1 ^1 #mobs:open unless block ^ ^ ^2 #mobs:open positioned ^ ^ ^1 run return run function mobs:hollow/haul/side_at
execute unless block ^ ^ ^1 #mobs:open run function mobs:hollow/haul/side_at

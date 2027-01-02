# Up to three blocks away: the wall on this side
execute if block ^ ^ ^1 #mobs:open unless block ^ ^-1 ^1 #mobs:open if block ^ ^ ^2 #mobs:open unless block ^ ^-1 ^2 #mobs:open unless block ^ ^ ^3 #mobs:open positioned ^ ^ ^2 run return run function mobs:hollow/haul/side_at
execute if block ^ ^ ^1 #mobs:open unless block ^ ^-1 ^1 #mobs:open unless block ^ ^ ^2 #mobs:open positioned ^ ^ ^1 run return run function mobs:hollow/haul/side_at
execute unless block ^ ^ ^1 #mobs:open run function mobs:hollow/haul/side_at

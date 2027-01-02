# Is there a wall right ahead? A trunk is not one
execute if block ^ ^ ^1 #mobs:open run return fail
execute if block ^ ^1 ^1 #mobs:open run return fail
execute if block ^ ^2 ^1 #mobs:open run return fail
execute if block ^ ^1 ^1 #minecraft:logs if block ^1 ^1 ^1 #mobs:open if block ^-1 ^1 ^1 #mobs:open run return fail
execute if block ^ ^1 ^1 #mobs:window run return fail
return 1

# In a block with the wall ahead. Does it end on the right?
scoreboard players remove #steps mobs.x 1
execute if score #steps mobs.x matches ..-16 run return fail
execute unless block ^-1 ^ ^ #mobs:open run return fail
execute unless block ^-1 ^1 ^ #mobs:open run return fail
execute unless block ^-1 ^2 ^ #mobs:open run return fail
execute if block ^-1 ^-1 ^ #mobs:open run return fail
execute if block ^-1 ^ ^1 #mobs:open if block ^-1 ^1 ^1 #mobs:open if block ^-1 ^2 ^1 #mobs:open run return run function mobs:hollow/corner/rate {x:-1,tag:"mobs.on_right"}
execute positioned ^-1 ^ ^ if function mobs:hollow/corner/wall run return run function mobs:hollow/corner/along_right
return fail

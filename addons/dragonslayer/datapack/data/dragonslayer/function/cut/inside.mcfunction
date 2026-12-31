# Runs as a mob, at the player: is it inside the cone?
execute rotated ~-$CUT_SIDE 0 positioned ^ ^ ^1000 unless entity @s[distance=..1000.4] run return fail
execute rotated ~$CUT_SIDE 0 positioned ^ ^ ^1000 unless entity @s[distance=..1000.4] run return fail
execute if entity @s[distance=..$CUT_RANGE] run return 1
# Its middle is too far away, but maybe the end of the cut is already inside it
execute facing entity @s feet rotated ~ 0 positioned ^ ^ ^$CUT_RANGE positioned ~-0.05 ~-1 ~-0.05 if entity @s[dx=0,dy=2,dz=0] positioned ~-0.9 ~ ~-0.9 if entity @s[dx=0,dy=2,dz=0] run return 1
return fail

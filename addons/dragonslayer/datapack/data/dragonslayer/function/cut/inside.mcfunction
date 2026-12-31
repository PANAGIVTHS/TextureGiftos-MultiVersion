# Runs as a mob, at the player: hit it if it is inside the cone. Each side of the cone is the edge
# of a huge circle, which is as good as a straight line. The circles are a bit bigger than needed,
# so that touching the edge of a mob is enough.
execute rotated ~-$CUT_SIDE 0 positioned ^ ^ ^1000 unless entity @s[distance=..1000.4] run return 0
execute rotated ~$CUT_SIDE 0 positioned ^ ^ ^1000 unless entity @s[distance=..1000.4] run return 0
$execute if entity @s[distance=..$(range)] at @s run return run function dragonslayer:cut/hit
# Its middle is too far away, but maybe the end of the cut is already inside it
$execute facing entity @s feet rotated ~ 0 positioned ^ ^ ^$(range) positioned ~-0.05 ~-1 ~-0.05 if entity @s[dx=0,dy=2,dz=0] positioned ~-0.9 ~ ~-0.9 if entity @s[dx=0,dy=2,dz=0] at @s run function dragonslayer:cut/hit

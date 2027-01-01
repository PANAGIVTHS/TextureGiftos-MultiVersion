# In front of a wall with a window high up, while it hunts
execute unless entity @s[tag=mobs.climbs] run return 0
execute facing entity @n[type=marker,tag=mobs.pane,distance=..12] feet run rotate @s ~ 0
function mobs:hollow/up/go
function mobs:hollow/anim/cling/play
tag @s add mobs.locked

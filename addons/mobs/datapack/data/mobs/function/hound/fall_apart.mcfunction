# A heap of bones. Hit it again now, and it stays one
tag @s add mobs.heap
attribute @s armor base set 0
function mobs:hound/anim/collapse/play
tag @s add mobs.locked
particle minecraft:item{item:"minecraft:bone"} ~ ~0.4 ~ 0.4 0.2 0.4 0.12 20

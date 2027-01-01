# It is not over yet: hit the heap
tag @s add mobs.heap
attribute @s armor base set 0
attribute @s knockback_resistance base set 1
function mobs:armor/anim/collapse/play
tag @s add mobs.locked
title @a[distance=..16] actionbar {text:"Hit the heap before it stands up again",color:"aqua"}

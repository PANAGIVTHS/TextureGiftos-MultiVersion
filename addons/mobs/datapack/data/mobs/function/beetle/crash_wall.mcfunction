# Into a wall: it lies on its back, and below it is soft
tag @s remove mobs.charging
function mobs:rig/push {power:-0.35,lift:0.3}
attribute @s armor base set 0
function mobs:beetle/anim/flip/play
tag @s add mobs.locked
tag @s add mobs.flipped

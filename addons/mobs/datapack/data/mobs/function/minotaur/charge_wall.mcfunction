tag @s remove mobs.charging
tag @s add mobs.crashed
attribute @s armor base set 0
function mobs:rig/push {power:-0.3,lift:0.2}
function mobs:minotaur/anim/stunned/play
tag @s add mobs.locked

execute as @e[type=interaction,tag=mobs.lid,distance=..2] if score @s mobs.id = #id mobs.id run kill @s
function mobs:rig/show
tag @s remove mobs.silent
function mobs:mimic/anim/wake/play
tag @s add mobs.locked

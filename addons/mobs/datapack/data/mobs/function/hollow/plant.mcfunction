# It is a tree again
tag @s remove mobs.stalking
tag @s remove mobs.angry
tag @s remove mobs.watched
function mobs:hollow/thaw
function mobs:hollow/anim/idle/play
tag @s add mobs.busy
tag @s add mobs.locked
scoreboard players set @s mobs.rest 0

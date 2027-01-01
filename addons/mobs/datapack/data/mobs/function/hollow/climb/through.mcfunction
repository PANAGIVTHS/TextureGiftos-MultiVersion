# Its whole body is in. It falls down inside
execute rotated as @n[type=marker,tag=mobs.hole] run function mobs:hollow/climb/inside {far:2.25}
function mobs:hollow/anim/drop_in/play
tag @s add mobs.locked

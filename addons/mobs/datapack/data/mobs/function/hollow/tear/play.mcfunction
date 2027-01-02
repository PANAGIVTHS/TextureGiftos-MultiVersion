# It stands in front of the wall, and takes it apart. From now on the marker is where it stands
execute as @n[type=marker,tag=mobs.hole] at @s if score #ground mobs.x matches 0 run tp @s ^ ^ ^-2
execute as @n[type=marker,tag=mobs.hole] at @s if score #ground mobs.x matches 1 run tp @s ^ ^-1 ^-2
execute as @n[type=marker,tag=mobs.hole] at @s if score #ground mobs.x matches 2 run tp @s ^ ^-2 ^-2
function mobs:hollow/climb/pin
function mobs:hollow/anim/tear_open/play
tag @s add mobs.locked
return 1

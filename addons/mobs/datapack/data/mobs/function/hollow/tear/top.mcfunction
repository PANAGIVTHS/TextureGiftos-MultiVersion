# And what is in the middle, with the beam above
execute at @n[type=marker,tag=mobs.hole] rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^2 ^2 run function mobs:hollow/tear/block
execute at @n[type=marker,tag=mobs.hole] rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^1 ^2 run function mobs:hollow/tear/block
execute at @n[type=marker,tag=mobs.hole] rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^ ^2 run function mobs:hollow/tear/block
function mobs:hollow/tear/noise

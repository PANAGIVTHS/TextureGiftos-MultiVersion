execute at @n[type=marker,tag=mobs.hole] rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^1 ^2 if block ~ ~ ~ #mobs:window run setblock ~ ~ ~ air destroy
execute at @n[type=marker,tag=mobs.hole] rotated as @n[type=marker,tag=mobs.hole] positioned ^ ^ ^2 if block ~ ~ ~ #minecraft:wooden_doors run setblock ~ ~ ~ air destroy
function mobs:hollow/climb/grip
function mobs:hollow/climb/strain

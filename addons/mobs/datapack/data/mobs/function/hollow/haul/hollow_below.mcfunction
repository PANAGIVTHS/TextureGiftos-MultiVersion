# Is somebody down there?
execute at @n[type=marker,tag=mobs.hole] positioned ~-4 ~-7 ~-4 unless entity @a[gamemode=!creative,gamemode=!spectator,dx=7,dy=6,dz=7] run return run function mobs:hollow/haul/falls_in
scoreboard players set @s mobs.haul 8
execute at @n[type=marker,tag=mobs.hole] facing entity @p[gamemode=!creative,gamemode=!spectator] feet run rotate @n[type=marker,tag=mobs.hole] ~ 0
function mobs:hollow/anim/through_the_ceiling/play
tag @s add mobs.locked

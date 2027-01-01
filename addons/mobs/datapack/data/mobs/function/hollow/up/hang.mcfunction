scoreboard players set @s mobs.wait 260
execute facing entity @p[tag=mobs.followed] feet run rotate @s ~ 0
execute on passengers at @s facing entity @p[tag=mobs.followed] feet run rotate @s ~ 0
function mobs:hollow/up/go
function mobs:hollow/anim/hang/play
tag @s add mobs.locked

scoreboard players set @s mobs.wait 60
function mobs:hollow/anim/snuff/play
execute at @s facing entity @n[type=marker,tag=mobs.wick] feet run rotate @s ~ 0
execute on passengers at @s facing entity @n[type=marker,tag=mobs.wick] feet run rotate @s ~ 0
tag @s add mobs.locked

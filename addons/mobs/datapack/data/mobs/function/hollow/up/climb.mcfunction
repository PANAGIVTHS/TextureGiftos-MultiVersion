scoreboard players add @s mobs.wait 80
execute facing entity @n[type=marker,tag=mobs.pane] feet run rotate @s ~ 0
execute on passengers at @s facing entity @n[type=marker,tag=mobs.pane] feet run rotate @s ~ 0
function mobs:hollow/up/go
function mobs:hollow/anim/cling/play
tag @s add mobs.locked

# Down on its knees, over them
tag @s remove mobs.angry
tag @s remove mobs.bashing
tag @s remove mobs.stalking
function mobs:hollow/nowhere
function mobs:hollow/thaw
execute at @s facing entity @n[type=mannequin,tag=mobs.corpse] feet run rotate @s ~ 0
execute on passengers at @s facing entity @n[type=mannequin,tag=mobs.corpse] feet run rotate @s ~ 0
function mobs:hollow/anim/feed/play
tag @s add mobs.locked

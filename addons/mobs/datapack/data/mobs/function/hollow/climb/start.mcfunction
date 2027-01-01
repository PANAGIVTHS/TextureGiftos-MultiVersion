# As the body, at it: straight to the hole with mobs.hole. Its model starts two blocks before it, where it was
execute facing entity @n[type=marker,tag=mobs.hole] feet run rotate @s ~ 0
execute store result score #yaw mobs.x run data get entity @s Rotation[0]
scoreboard players add #yaw mobs.x 405
scoreboard players operation #yaw mobs.x /= #90 mobs.x
scoreboard players operation #yaw mobs.x *= #90 mobs.x
scoreboard players remove #yaw mobs.x 360
# Through a doorway or an empty hole it goes the way it looks, and straight through the wall
execute if entity @n[type=marker,tag=mobs.hole,tag=mobs.passage] run function mobs:hollow/climb/passage
execute store result entity @s Rotation[0] float 1 run scoreboard players get #yaw mobs.x
execute store result storage mobs: climb.yaw int 1 run scoreboard players get #yaw mobs.x
function mobs:hollow/climb/to with storage mobs: climb
tag @s remove mobs.up
tag @s remove mobs.climbs
tag @s remove mobs.still
tag @s remove mobs.posing
tag @s remove mobs.through
tag @s add mobs.climbing
tag @s add mobs.bashing

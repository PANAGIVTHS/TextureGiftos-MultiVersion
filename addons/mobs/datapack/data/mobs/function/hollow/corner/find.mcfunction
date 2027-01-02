# As it, at it: the corner of a wall where it can just see them (mobs.prey). It goes along a wall until that ends. The first tries
# start close to where it is, later ones further away. The place gets a marker with mobs.spot
scoreboard players set #tries mobs.x 24
execute facing entity @a[tag=mobs.prey,limit=1] feet run summon marker ~ ~ ~ {Tags:["mobs.compass"]}
execute as @e[type=marker,tag=mobs.compass] at @s facing entity @a[tag=mobs.prey,limit=1] feet run rotate @s ~ 0
execute store result score #way mobs.x run data get entity @e[type=marker,tag=mobs.compass,limit=1] Rotation[0]
kill @e[type=marker,tag=mobs.compass]
scoreboard players add #way mobs.x 405
scoreboard players operation #way mobs.x /= #90 mobs.x
scoreboard players operation #way mobs.x *= #90 mobs.x
scoreboard players remove #way mobs.x 360
function mobs:hollow/corner/try
kill @e[type=marker,tag=mobs.foot]
execute unless entity @e[type=marker,tag=mobs.spot] run return fail
tag @s add mobs.at_corner
tag @s remove mobs.on_left
execute if entity @e[type=marker,tag=mobs.spot,tag=mobs.on_left] run tag @s add mobs.on_left
execute store result score @s mobs.facing run scoreboard players get #yaw mobs.x
return 1

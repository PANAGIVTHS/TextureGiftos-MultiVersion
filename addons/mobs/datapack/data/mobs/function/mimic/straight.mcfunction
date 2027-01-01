# Its front looks at whoever put it there, along one of the four directions
execute store result score #yaw mobs.x run random value 0..3
execute if entity @p[distance=..8] facing entity @p feet run summon marker ~ ~ ~ {Tags:["mobs.yaw"]}
execute if entity @p[distance=..8] facing entity @p feet as @e[type=marker,tag=mobs.yaw] run rotate @s ~ 0
execute store result score #yaw0 mobs.x run data get entity @e[type=marker,tag=mobs.yaw,limit=1] Rotation[0]
execute if entity @e[type=marker,tag=mobs.yaw] run scoreboard players operation #yaw mobs.x = #yaw0 mobs.x
execute if entity @e[type=marker,tag=mobs.yaw] run scoreboard players add #yaw mobs.x 405
execute if entity @e[type=marker,tag=mobs.yaw] run scoreboard players set #90 mobs.x 90
execute if entity @e[type=marker,tag=mobs.yaw] run scoreboard players operation #yaw mobs.x /= #90 mobs.x
execute if entity @e[type=marker,tag=mobs.yaw] run scoreboard players set #90 mobs.x 4
execute if entity @e[type=marker,tag=mobs.yaw] run scoreboard players operation #yaw mobs.x %= #90 mobs.x
kill @e[type=marker,tag=mobs.yaw]
tag @s remove mobs.kept
execute if score #yaw mobs.x matches 0 on passengers run rotate @s 0 0
execute if score #yaw mobs.x matches 1 on passengers run rotate @s 90 0
execute if score #yaw mobs.x matches 2 on passengers run rotate @s 180 0
execute if score #yaw mobs.x matches 3 on passengers run rotate @s 270 0

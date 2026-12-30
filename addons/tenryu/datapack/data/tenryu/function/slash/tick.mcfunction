scoreboard players add @s tenryu.age 1
execute if score @s tenryu.age matches 1 run data merge entity @s {start_interpolation:0,interpolation_duration:$SLASH_TICKS,transformation:{scale:[1.9f,1.9f,1.9f]}}

# Hit everything around it once, in the name of its owner
scoreboard players operation #slash tenryu.id = @s tenryu.id
execute as @a if score @s tenryu.id = #slash tenryu.id run tag @s add tenryu.owner
execute as @e[distance=..2.6,tag=!tenryu.owner,type=!#tenryu:not_hit] unless score @s tenryu.hit = #slash tenryu.id run function tenryu:slash/hit
tag @a remove tenryu.owner

particle minecraft:sculk_soul ~ ~ ~ 0.9 0.1 0.9 0.01 2
execute if score @s tenryu.age matches $SLASH_TICKS.. run return run kill @s
execute unless block ^ ^ ^1.4 #minecraft:replaceable run return run function tenryu:slash/wall
tp @s ^ ^ ^1.4

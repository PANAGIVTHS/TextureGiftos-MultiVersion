# Runs as the new slash, facing where its owner looks
tag @s add tenryu.slash
tp @s ~ ~ ~ ~ ~
data merge entity @s {item:{id:"minecraft:echo_shard",count:1,components:{"minecraft:item_model":"mcd:tenryu/crescent"}},item_display:"none",brightness:{sky:15,block:15},teleport_duration:1,view_range:2f,transformation:{left_rotation:[-0.1227878f,0.6963642f,0.1227878f,0.6963642f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.7f,0.7f,0.7f]}}
scoreboard players operation @s tenryu.id = #next tenryu.id
scoreboard players set @s tenryu.age 0

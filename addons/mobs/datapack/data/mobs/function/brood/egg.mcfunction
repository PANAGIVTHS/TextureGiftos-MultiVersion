# Macro-free: here
summon marker ~ ~ ~ {Tags:["mobs.egg_sac"]}
scoreboard players set @n[type=marker,tag=mobs.egg_sac,distance=..0.5] mobs.time 120
summon block_display ~ ~ ~ {Tags:["mobs.egg_shell"],block_state:{Name:"minecraft:turtle_egg",id:"minecraft:turtle_egg"},transformation:{translation:[-1.05f,-0.05f,-1.05f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2.6f,2.2f,2.6f]}}
summon interaction ~ ~ ~ {Tags:["mobs.egg_touch"],width:1f,height:1f}
particle minecraft:item_slime ~ ~0.2 ~ 0.3 0.1 0.3 0.03 10

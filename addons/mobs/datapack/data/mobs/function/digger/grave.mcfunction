# A fresh grave: only a mound that the wind takes again
execute rotated ~ 0 positioned ^ ^ ^1.2 run summon block_display ~ ~ ~ {Tags:["mobs.grave"],block_state:{Name:"minecraft:coarse_dirt",id:"minecraft:coarse_dirt"},transformation:{translation:[-0.4f,-0.02f,-0.9f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.8f,0.14f,1.8f]}}
execute rotated ~ 0 positioned ^ ^ ^1.2 run summon block_display ~ ~ ~ {Tags:["mobs.grave"],block_state:{Name:"minecraft:mossy_cobblestone",id:"minecraft:mossy_cobblestone"},transformation:{translation:[-0.3f,0f,0.85f],left_rotation:[0.06f,0f,0.05f,0.997f],right_rotation:[0f,0f,0f,1f],scale:[0.6f,0.8f,0.14f]}}
scoreboard players set @e[type=block_display,tag=mobs.grave,distance=..3] mobs.time 300
playsound minecraft:block.gravel.place hostile @a ~ ~ ~ 1 0.7

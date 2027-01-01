summon item_display ~ ~ ~ {teleport_duration:2,billboard:"center",brightness:{sky:15,block:15},item:{id:"minecraft:soul_lantern",count:1},Tags:["mobs.false_light","mobs.zone_part"],transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.7f,0.7f,0.7f]}}
scoreboard players set @n[type=item_display,tag=mobs.false_light,distance=..0.5] mobs.time 160

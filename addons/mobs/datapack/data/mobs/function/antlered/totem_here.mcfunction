summon block_display ~ ~ ~ {Tags:["mobs.totem","mobs.totem_main"],block_state:{Name:"minecraft:oak_log",id:"minecraft:oak_log"},transformation:{translation:[-0.225f,0f,-0.225f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.45f,2f,0.45f]}}
summon block_display ~ ~ ~ {Tags:["mobs.totem"],block_state:{Name:"minecraft:bone_block",id:"minecraft:bone_block"},transformation:{translation:[-0.3f,1.9f,-0.3f],left_rotation:[0f,0.2f,0f,0.98f],right_rotation:[0f,0f,0f,1f],scale:[0.6f,0.5f,0.6f]}}
summon block_display ~ ~ ~ {Tags:["mobs.totem"],block_state:{Name:"minecraft:moss_block",id:"minecraft:moss_block"},transformation:{translation:[-0.35f,0f,-0.35f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.7f,0.25f,0.7f]}}
summon block_display ~ ~ ~ {Tags:["mobs.totem"],block_state:{Name:"minecraft:oak_fence",id:"minecraft:oak_fence"},transformation:{translation:[-0.75f,1.9f,-0.75f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.5f,0.9f,1.5f]}}
summon interaction ~ ~ ~ {Tags:["mobs.totem_touch"],width:1f,height:2.5f}
scoreboard players set @n[type=block_display,tag=mobs.totem_main] mobs.state 3
playsound minecraft:block.wood.place hostile @a ~ ~ ~ 1.5 0.6
title @a[distance=..40] actionbar {text:"Break the totem: it heals him",color:"green"}

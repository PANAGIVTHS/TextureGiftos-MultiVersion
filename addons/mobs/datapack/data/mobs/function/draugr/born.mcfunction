# He stands in a block of ice since he died
tag @s add mobs.frozen
tag @s add mobs.silent
function mobs:rig/hide
function mobs:rig/no_labels
attribute @s armor base set 20
attribute @s knockback_resistance base set 1
summon block_display ~ ~ ~ {Tags:["mobs.ice"],block_state:{Name:"minecraft:ice",id:"minecraft:ice"},transformation:{translation:[-0.625f,0f,-0.625f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.25f,2.3f,1.25f]}}
summon block_display ~ ~ ~ {Tags:["mobs.ice"],block_state:{Name:"minecraft:packed_ice",id:"minecraft:packed_ice"},transformation:{translation:[-0.75f,0f,-0.75f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.5f,0.3f,1.5f]}}
summon block_display ~ ~ ~ {Tags:["mobs.ice"],block_state:{Name:"minecraft:blue_ice",id:"minecraft:blue_ice"},transformation:{translation:[0.25f,0f,-0.75f],left_rotation:[0.05f,0.3f,0.08f,0.95f],right_rotation:[0f,0f,0f,1f],scale:[0.5f,1.1f,0.5f]}}
summon block_display ~ ~ ~ {Tags:["mobs.ice"],block_state:{Name:"minecraft:packed_ice",id:"minecraft:packed_ice"},transformation:{translation:[-0.8f,0f,0.2f],left_rotation:[-0.06f,0.5f,0.05f,0.86f],right_rotation:[0f,0f,0f,1f],scale:[0.45f,0.8f,0.45f]}}

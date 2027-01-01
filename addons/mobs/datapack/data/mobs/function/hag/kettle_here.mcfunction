execute unless block ~ ~ ~ #mobs:open run return 0
summon block_display ~ ~ ~ {Tags:["mobs.cauldron"],block_state:{Name:"minecraft:cauldron",id:"minecraft:cauldron"},transformation:{translation:[-0.5f,0f,-0.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f]}}
summon block_display ~ ~ ~ {Tags:["mobs.cauldron","mobs.brew"],block_state:{Name:"minecraft:lime_stained_glass",id:"minecraft:lime_stained_glass"},brightness:{sky:12,block:12},transformation:{translation:[-0.4f,0.75f,-0.4f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.8f,0.1f,0.8f]}}
summon block_display ~ ~ ~ {Tags:["mobs.cauldron"],block_state:{Name:"minecraft:campfire",id:"minecraft:campfire"},transformation:{translation:[-0.45f,-0.02f,-0.45f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.9f,0.5f,0.9f]}}
playsound minecraft:block.metal.place hostile @a ~ ~ ~ 1 0.7

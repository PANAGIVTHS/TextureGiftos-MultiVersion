# They come out
summon block_display ~ ~ ~ {Tags:["mobs.debris","mobs.new_part"],block_state:{Name:"minecraft:mangrove_roots",id:"minecraft:mangrove_roots"},transformation:{translation:[-0.25f,0f,-0.25f],left_rotation:[0.13f,0.2f,0.08f,0.967f],right_rotation:[0f,0f,0f,1f],scale:[0.5f,1.7f,0.5f]}}
summon block_display ~ ~ ~ {Tags:["mobs.debris","mobs.new_part"],block_state:{Name:"minecraft:mangrove_roots",id:"minecraft:mangrove_roots"},transformation:{translation:[0.15f,0f,-0.1f],left_rotation:[-0.2f,0.4f,-0.15f,0.88f],right_rotation:[0f,0f,0f,1f],scale:[0.35f,1.2f,0.35f]}}
summon block_display ~ ~ ~ {Tags:["mobs.debris","mobs.new_part"],block_state:{Name:"minecraft:hanging_roots",id:"minecraft:hanging_roots"},transformation:{translation:[-0.65f,0f,-0.65f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.3f,1.1f,1.3f]}}
function mobs:wild/debris {time:30}
playsound minecraft:block.mangrove_roots.break hostile @a ~ ~ ~ 1.2 0.6
playsound minecraft:entity.evoker_fangs.attack hostile @a ~ ~ ~ 0.6 0.6
particle minecraft:block{block_state:"minecraft:rooted_dirt"} ~ ~0.3 ~ 0.4 0.3 0.4 0.1 35
execute if entity @s[tag=mobs.snare] as @e[distance=..1.5,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:wild/caught_mandrake
execute if entity @s[tag=mobs.thorn] as @e[distance=..1.5,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:wild/caught_antlered

# As the place, at it
summon block_display ~ ~ ~ {Tags:["mobs.debris","mobs.new_part"],block_state:{Name:"minecraft:redstone_block",id:"minecraft:redstone_block"},transformation:{translation:[-0.17f,0f,-0.17f],left_rotation:[0.05f,0.38f,0.05f,0.92f],right_rotation:[0f,0f,0f,1f],scale:[0.34f,1.9f,0.34f]}}
summon block_display ~ ~ ~ {Tags:["mobs.debris","mobs.new_part"],block_state:{Name:"minecraft:redstone_block",id:"minecraft:redstone_block"},transformation:{translation:[-0.12f,0f,-0.12f],left_rotation:[0.2f,0.3f,-0.1f,0.92f],right_rotation:[0f,0f,0f,1f],scale:[0.24f,1.2f,0.24f]}}
summon block_display ~ ~ ~ {Tags:["mobs.debris","mobs.new_part"],block_state:{Name:"minecraft:redstone_block",id:"minecraft:redstone_block"},transformation:{translation:[-0.11f,0f,-0.11f],left_rotation:[-0.2f,0.5f,0.12f,0.83f],right_rotation:[0f,0f,0f,1f],scale:[0.22f,1f,0.22f]}}
function mobs:wild/debris {time:16}
playsound minecraft:entity.evoker_fangs.attack hostile @a ~ ~ ~ 0.8 0.7
particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~0.4 ~ 0.3 0.4 0.3 0.1 20
execute as @e[distance=..1.3,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $COUNTESS_SPIKE minecraft:mob_attack by @n[type=mannequin,tag=mobs.countess,distance=..64]
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.16} run function mobs:countess/spill

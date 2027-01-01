summon item_display ~ ~1.2 ~ {Tags:["mobs.orbiting","mobs.new_part"],teleport_duration:1,item:{id:"minecraft:bone",count:1},transformation:{translation:[0f,0f,0f],left_rotation:[0.707f,0f,0f,0.707f],right_rotation:[0f,0f,0f,1f],scale:[2f,2f,2f]}}
scoreboard players set @e[type=item_display,tag=mobs.new_part,distance=..2] mobs.time 130
rotate @n[type=item_display,tag=mobs.new_part] ~ 0
tag @e[type=item_display,tag=mobs.new_part,distance=..2] remove mobs.new_part

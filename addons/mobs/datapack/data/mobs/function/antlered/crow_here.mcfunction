# Macro: {number,beat}. A body and two wings
summon item_display ~ ~3 ~ {Tags:["mobs.crow","mobs.new_part"],teleport_duration:2,view_range:2f,item:{id:"minecraft:stick",count:1,components:{"minecraft:item_model":"mobs:antlered_crow"}},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.75f,0.75f,0.75f]}}
summon item_display ~ ~3 ~ {Tags:["mobs.crow","mobs.new_part","mobs.crow_r"],teleport_duration:2,view_range:2f,item:{id:"minecraft:stick",count:1,components:{"minecraft:item_model":"mobs:antlered_crow_wing"}},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,-0.423f,0.906f],right_rotation:[0f,0f,0f,1f],scale:[0.75f,0.75f,0.75f]}}
summon item_display ~ ~3 ~ {Tags:["mobs.crow","mobs.new_part","mobs.crow_l"],teleport_duration:2,view_range:2f,item:{id:"minecraft:stick",count:1,components:{"minecraft:item_model":"mobs:antlered_crow_wing"}},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0.906f,-0.423f],right_rotation:[0f,0f,0f,1f],scale:[0.75f,0.75f,0.75f]}}
$scoreboard players set @e[type=item_display,tag=mobs.new_part,distance=..6] mobs.state $(number)
$scoreboard players set @e[type=item_display,tag=mobs.new_part,distance=..6] mobs.time $(beat)
tag @e[type=item_display,tag=mobs.new_part,distance=..6] remove mobs.new_part

summon item_display ~ ~ ~ {Tags:["mobs.missile","mobs.new_part"],teleport_duration:1,item:{id:"minecraft:stick",count:1,components:{"minecraft:item_model":"mobs:assassin_dagger"}},transformation:{translation:[0f,0f,0f],left_rotation:[0.7071f,0f,0f,0.7071f],right_rotation:[0f,0f,0f,1f],scale:[0.8f,0.8f,0.8f]}}
scoreboard players set @e[type=item_display,tag=mobs.new_part,distance=..1] mobs.x $ASSASSIN_KNIFE
scoreboard players set @e[type=item_display,tag=mobs.new_part,distance=..1] mobs.time 24
execute as @e[type=item_display,tag=mobs.new_part,distance=..1] run function mobs:rig/missile_start

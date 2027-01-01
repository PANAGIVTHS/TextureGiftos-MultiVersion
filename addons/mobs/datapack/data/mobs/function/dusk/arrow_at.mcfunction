# Macro: {damage}
particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0.08 6
summon item_display ~ ~ ~ {Tags:["mobs.dusk_arrow","mobs.new_part"],teleport_duration:1,view_range:3f,brightness:{sky:15,block:15},item:{id:"minecraft:stick",count:1,components:{"minecraft:item_model":"mobs:dusk_arrow"}},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f]}}
$scoreboard players set @e[type=item_display,tag=mobs.new_part,tag=mobs.dusk_arrow] mobs.x $(damage)
scoreboard players set @e[type=item_display,tag=mobs.new_part,tag=mobs.dusk_arrow] mobs.time 30
execute as @e[type=item_display,tag=mobs.new_part,tag=mobs.dusk_arrow] run function mobs:rig/missile_start

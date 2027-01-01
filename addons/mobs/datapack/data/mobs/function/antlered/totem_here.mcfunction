# It grows out of the ground, and looks at whoever is nearest
summon item_display ~ ~ ~ {Tags:["mobs.totem","mobs.totem_main"],item:{id:"minecraft:stick",count:1,components:{"minecraft:item_model":"mobs:antlered_totem"}},transformation:{translation:[0f,-1.6f,0f],left_rotation:[0f,0.7f,0f,0.71f],right_rotation:[0f,0f,0f,1f],scale:[0.5f,0.5f,0.5f]}}
execute as @n[type=item_display,tag=mobs.totem_main] at @s facing entity @p[distance=..48] feet run rotate @s ~ 0
summon interaction ~ ~ ~ {Tags:["mobs.totem_touch"],width:1.3f,height:3.2f,response:1b}
scoreboard players set @n[type=item_display,tag=mobs.totem_main] mobs.state 4
schedule function mobs:antlered/totem_grow 2t append
playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 1.6 0.5
playsound minecraft:block.wood.place hostile @a ~ ~ ~ 1.5 0.6
playsound minecraft:entity.allay.ambient_without_item hostile @a ~ ~ ~ 1 0.5
particle minecraft:block{block_state:"minecraft:rooted_dirt"} ~ ~0.2 ~ 0.7 0.2 0.7 0.1 60
title @a[distance=..40] actionbar {text:"Break the totem: it heals him",color:"green"}

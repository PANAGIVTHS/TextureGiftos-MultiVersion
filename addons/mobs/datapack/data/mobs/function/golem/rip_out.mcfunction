playsound minecraft:block.stone.break hostile @a ~ ~ ~ 2 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^0.3 ^1.8 0.7 0.2 0.7 0.1 50
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^0.6 ^2 run summon item_display ~ ~ ~ {Tags:["mobs.held_rock","mobs.new_part"],teleport_duration:2,item:{id:"minecraft:cobblestone",count:1},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0.3f,0f,0.95f],right_rotation:[0f,0f,0f,1f],scale:[1.3f,1.3f,1.3f]}}
scoreboard players operation @e[type=item_display,tag=mobs.new_part,distance=..5] mobs.id = @s mobs.id
scoreboard players set @e[type=item_display,tag=mobs.new_part,distance=..5] mobs.time 0
tag @e[type=item_display,tag=mobs.new_part,distance=..5] remove mobs.new_part

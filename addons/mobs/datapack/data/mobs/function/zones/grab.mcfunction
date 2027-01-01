# They are out
summon item_display ~0.35 ~-0.9 ~0.1 {Tags:["mobs.zone_part","mobs.new_hand"],item:{id:"minecraft:bone",count:1},transformation:{translation:[0f,0f,0f],left_rotation:{axis:[0f,0f,1f],angle:0.35f},right_rotation:{axis:[0f,0f,1f],angle:0.785f},scale:[1.5f,1.5f,2.5f]}}
summon item_display ~-0.35 ~-0.9 ~0.2 {Tags:["mobs.zone_part","mobs.new_hand"],item:{id:"minecraft:bone",count:1},transformation:{translation:[0f,0f,0f],left_rotation:{axis:[0f,0f,-1f],angle:0.35f},right_rotation:{axis:[0f,0f,1f],angle:0.785f},scale:[1.5f,1.5f,2.5f]}}
summon item_display ~0.05 ~-0.9 ~-0.35 {Tags:["mobs.zone_part","mobs.new_hand"],item:{id:"minecraft:bone",count:1},transformation:{translation:[0f,0f,0f],left_rotation:{axis:[1f,0f,0f],angle:0.35f},right_rotation:{axis:[0f,0f,1f],angle:0.785f},scale:[1.5f,1.5f,2.5f]}}
summon item_display ~-0.05 ~-0.9 ~0.42 {Tags:["mobs.zone_part","mobs.new_hand"],item:{id:"minecraft:bone",count:1},transformation:{translation:[0f,0f,0f],left_rotation:{axis:[-1f,0f,0f],angle:0.35f},right_rotation:{axis:[0f,0f,1f],angle:0.785f},scale:[1.5f,1.5f,2.5f]}}
playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 1.2 0.6
playsound minecraft:entity.skeleton.hurt hostile @a ~ ~ ~ 1 0.5
particle minecraft:block{block_state:"minecraft:soul_soil"} ~ ~0.3 ~ 0.4 0.3 0.4 0.1 40
execute as @e[distance=..1.25,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run function mobs:zones/held

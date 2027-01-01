# As the first part of its model. It leaves the head it wore
execute as @e[type=item_display,tag=mobs.is_face,distance=..4] if score @s mobs.id = #id mobs.id if data entity @s data.look.profile if predicate {condition:"random_chance",type:"random_chance",chance:0.5} run function mobs:skinwalker/drop_head

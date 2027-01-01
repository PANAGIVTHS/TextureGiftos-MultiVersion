summon item ~ ~ ~ {Tags:["mobs.new_head"],Item:{id:"minecraft:player_head",count:1}}
data modify entity @n[type=item,tag=mobs.new_head] Item.components."minecraft:profile" set from entity @s data.look.profile
tag @e[type=item,tag=mobs.new_head] remove mobs.new_shot

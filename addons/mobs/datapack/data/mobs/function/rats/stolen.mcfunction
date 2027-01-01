# As a player with food in their hand: one of it falls down
summon item ~ ~0.8 ~ {PickupDelay:60,Tags:["mobs.new_part"],Item:{id:"minecraft:bread",count:1}}
data modify entity @n[type=item,tag=mobs.new_part,distance=..2] Item set from entity @s SelectedItem
data modify entity @n[type=item,tag=mobs.new_part,distance=..2] Item.count set value 1
tag @e[type=item,tag=mobs.new_part,distance=..2] remove mobs.new_part
item modify entity @s weapon.mainhand {type:"minecraft:set_count",function:"minecraft:set_count",count:-1,add:true}
playsound minecraft:entity.item.pickup hostile @a ~ ~ ~ 1 0.6

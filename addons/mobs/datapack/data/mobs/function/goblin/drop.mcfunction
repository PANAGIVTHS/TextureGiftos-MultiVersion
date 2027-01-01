summon item ~ ~-0.6 ~ {Tags:["mobs.new_shot"],Item:{id:"minecraft:stone",count:1},Glowing:1b,Invulnerable:1b}
data modify entity @n[type=item,tag=mobs.new_shot] Item set from entity @s item
tag @e[type=item,tag=mobs.new_shot] remove mobs.new_shot
kill @s

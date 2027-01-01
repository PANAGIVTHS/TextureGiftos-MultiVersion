# As it, at whoever it just killed. What is left of them stays here
tag @s add mobs.fed
tag @s remove mobs.held
kill @e[type=mannequin,tag=mobs.corpse]
summon mannequin ~ ~ ~ {Tags:["mobs.corpse","mobs.new_part"],pose:"sleeping",immovable:true,hide_description:true,Invulnerable:true,Silent:true,CustomNameVisible:false}
# Their own skin
summon item_display ~ ~ ~ {Tags:["mobs.face"]}
execute as @p[scores={mobs.deaths=1..}] run function mobs:hollow/kill/face
data modify entity @n[type=mannequin,tag=mobs.new_part] profile set from entity @n[type=item_display,tag=mobs.face] item.components."minecraft:profile"
kill @e[type=item_display,tag=mobs.face]
execute as @e[type=mannequin,tag=mobs.new_part] run function mobs:rig/hide
execute as @e[type=mannequin,tag=mobs.new_part] run function mobs:rig/no_labels
tag @e[type=mannequin,tag=mobs.new_part] remove mobs.new_part

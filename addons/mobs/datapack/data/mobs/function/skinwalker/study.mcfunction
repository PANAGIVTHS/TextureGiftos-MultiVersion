# Remembers what the player with the tag mobs.studied looks like and wears, on the part that is its face. Macro: {as}: look or prey
data modify storage mobs: look set value {worn:{}}
summon item_display ~ ~ ~ {Tags:["mobs.canvas"]}
execute as @a[tag=mobs.studied,limit=1] run loot replace entity @n[type=item_display,tag=mobs.canvas] contents loot mobs:skinwalker_face
data modify storage mobs: look.profile set from entity @n[type=item_display,tag=mobs.canvas] item.components."minecraft:profile"
kill @e[type=item_display,tag=mobs.canvas]
execute as @a[tag=mobs.studied,limit=1] run function mobs:skinwalker/study_worn
tag @a remove mobs.studied
$execute on passengers if entity @s[tag=mobs.is_face] run data modify entity @s data.$(as) set from storage mobs: look

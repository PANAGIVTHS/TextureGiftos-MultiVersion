# As a player, anywhere loaded: what they look like, as look in storage mobs:
data modify storage mobs: look set value {worn:{}}
summon item_display ~ ~ ~ {Tags:["mobs.canvas"]}
loot replace entity @n[type=item_display,tag=mobs.canvas] contents loot mobs:skinwalker_face
data modify storage mobs: look.profile set from entity @n[type=item_display,tag=mobs.canvas] item.components."minecraft:profile"
kill @e[type=item_display,tag=mobs.canvas]
execute store result storage mobs: look.pid int 1 run scoreboard players get @s mobs.pid
function mobs:skinwalker/study_worn

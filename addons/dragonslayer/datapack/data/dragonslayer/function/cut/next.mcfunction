# One picture per tick
scoreboard players add @s dragonslayer 1
execute if score @s dragonslayer matches $LOOK_FRAMES.. run return run kill @s
execute store result storage dragonslayer: look.frame int 1 run scoreboard players get @s dragonslayer
function dragonslayer:cut/picture with storage dragonslayer: look

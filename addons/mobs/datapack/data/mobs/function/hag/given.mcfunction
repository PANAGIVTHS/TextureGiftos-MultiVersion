# Is it what she wanted? Then mobs.fed
tag @s remove mobs.fed
execute if score @s mobs.wait matches 1 as @e[type=item,distance=..9] if items entity @s contents brown_mushroom run tag @s add mobs.for_brew
execute if score @s mobs.wait matches 2 as @e[type=item,distance=..9] if items entity @s contents spider_eye run tag @s add mobs.for_brew
execute if score @s mobs.wait matches 3 as @e[type=item,distance=..9] if items entity @s contents bone run tag @s add mobs.for_brew
execute if score @s mobs.wait matches 4 as @e[type=item,distance=..9] if items entity @s contents slime_ball run tag @s add mobs.for_brew
execute if score @s mobs.wait matches 5 as @e[type=item,distance=..9] if items entity @s contents sugar run tag @s add mobs.for_brew
execute if entity @e[type=item,tag=mobs.for_brew,distance=..9] run tag @s add mobs.fed
execute as @e[type=item,tag=mobs.for_brew,distance=..9] run function mobs:more/eaten
tag @e[type=item,tag=mobs.for_brew] remove mobs.for_brew

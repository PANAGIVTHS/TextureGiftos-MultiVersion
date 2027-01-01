execute if entity @e[type=mannequin,tag=mobs.hollow,distance=..110] run return run scoreboard players set @s mobs.wait 0
scoreboard players add @s mobs.wait 1
execute if score @s mobs.wait matches 60.. run kill @s

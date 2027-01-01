# Beside the king they take turns, see king/turns. He renews this, so without him they all fight
scoreboard players remove @s mobs.near 1
execute if score @s mobs.near matches 0 run tag @s remove mobs.group
execute if score @s mobs.near matches 0 run tag @s remove mobs.turn

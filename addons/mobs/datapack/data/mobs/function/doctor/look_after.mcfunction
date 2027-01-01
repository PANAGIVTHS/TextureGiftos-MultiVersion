# Does anyone on its side need it?
tag @s remove mobs.needed
scoreboard players set #need mobs.x 0
execute as @e[type=mannequin,tag=mobs.mob,distance=..10] run function mobs:doctor/is_hurt
execute if score #need mobs.x matches 1.. run tag @s add mobs.needed

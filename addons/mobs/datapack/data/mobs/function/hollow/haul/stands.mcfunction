# It stands on the edge. Is there another wall right ahead, and is it still not up there?
execute as @n[type=marker,tag=mobs.hole] at @s positioned ~ ~0.3 ~ align xyz run tp @s ~0.5 ~ ~0.5
scoreboard players set @s mobs.left 0
execute at @n[type=marker,tag=mobs.hole] rotated as @n[type=marker,tag=mobs.hole] run function mobs:hollow/haul/measure
execute if score #high mobs.x matches 1.. run scoreboard players operation @s mobs.left = #high mobs.x
function mobs:hollow/haul/next

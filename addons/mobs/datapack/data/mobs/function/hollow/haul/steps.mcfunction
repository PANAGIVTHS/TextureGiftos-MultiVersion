execute if score @s mobs.beat matches 3..9 as @n[type=marker,tag=mobs.hole] at @s run tp @s ~ ~0.1428571 ~
execute if score @s mobs.beat matches 8..14 as @n[type=marker,tag=mobs.hole] at @s run tp @s ^ ^ ^0.1428571
execute unless score @s mobs.beat matches 16.. run return 0
function mobs:hollow/haul/stands

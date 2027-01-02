# 2 blocks up, then one on
execute if score @s mobs.beat matches 7..18 as @n[type=marker,tag=mobs.hole] at @s run tp @s ~ ~0.1666667 ~
execute if score @s mobs.beat matches 19..26 as @n[type=marker,tag=mobs.hole] at @s run tp @s ^ ^ ^0.125
execute unless score @s mobs.beat matches 30.. run return 0
function mobs:hollow/haul/stands

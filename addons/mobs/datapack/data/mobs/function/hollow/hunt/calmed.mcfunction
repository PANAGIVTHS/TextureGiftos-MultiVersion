# It stalks again, unless somebody came after it
tag @s remove mobs.wounded
tag @s add mobs.stalking
execute if entity @s[tag=!mobs.angry] run function mobs:hollow/pose

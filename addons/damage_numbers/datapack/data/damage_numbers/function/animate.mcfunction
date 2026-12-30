# Fly to one side in an arc, and fade
scoreboard players add @s damage_numbers.age 1
execute if entity @s[tag=damage_numbers.left_near] run function damage_numbers:path/left_near
execute if entity @s[tag=damage_numbers.left_far] run function damage_numbers:path/left_far
execute if entity @s[tag=damage_numbers.right_near] run function damage_numbers:path/right_near
execute if entity @s[tag=damage_numbers.right_far] run function damage_numbers:path/right_far
execute if score @s damage_numbers.age matches $END_AGE.. run kill @s

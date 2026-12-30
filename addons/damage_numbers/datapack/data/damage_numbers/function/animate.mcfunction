# Pop up, rise, fade
scoreboard players add @s damage_numbers.age 1
$STEPS
execute if score @s damage_numbers.age matches 23.. run kill @s

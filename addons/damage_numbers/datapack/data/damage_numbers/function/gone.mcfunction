$execute as $(id) at @s run function damage_numbers:killed
$scoreboard players reset $(id) damage_numbers.health
$data remove storage damage_numbers: mobs[{id:"$(id)"}]

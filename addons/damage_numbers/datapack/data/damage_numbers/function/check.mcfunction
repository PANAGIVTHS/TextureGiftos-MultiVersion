# Runs as each mob near a player who just hit something
scoreboard players set #mine damage_numbers 0
execute on attacker if entity @s[tag=damage_numbers.hit] run scoreboard players set #mine damage_numbers 1
execute if score #mine damage_numbers matches 0 run return 0
scoreboard players operation #amount damage_numbers = @s damage_numbers.health
function damage_numbers:remember
function damage_numbers:count_crits
scoreboard players operation #amount damage_numbers -= @s damage_numbers.health
execute if score #amount damage_numbers matches 1.. at @s run function damage_numbers:show_tenths

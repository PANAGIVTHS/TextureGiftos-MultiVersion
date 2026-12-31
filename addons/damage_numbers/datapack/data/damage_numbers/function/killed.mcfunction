# The number for a killing hit is the health the mob had left
execute unless data entity @s {DeathTime:0s} run return 0
scoreboard players set #mine damage_numbers 0
execute on attacker if entity @s[tag=damage_numbers.kill] run scoreboard players set #mine damage_numbers 1
execute if score #mine damage_numbers matches 0 run return 0
function damage_numbers:count_crits
scoreboard players operation #amount damage_numbers = @s damage_numbers.health
execute if score #amount damage_numbers matches 1.. run function damage_numbers:show_tenths

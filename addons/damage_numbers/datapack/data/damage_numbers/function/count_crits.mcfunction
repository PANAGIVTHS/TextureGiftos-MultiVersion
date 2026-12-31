# Runs as the target: the crit level of this hit
scoreboard players set #crits damage_numbers 0
execute on attacker if entity @s[tag=damage_numbers.falling] run scoreboard players add #crits damage_numbers 1
execute if score @s damage_numbers.crits matches 1.. run scoreboard players operation #crits damage_numbers += @s damage_numbers.crits
scoreboard players reset @s damage_numbers.crits

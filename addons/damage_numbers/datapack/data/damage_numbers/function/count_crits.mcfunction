# Runs as the target. Another addon can mark its own crits with the tag damage_numbers.crit.
scoreboard players set #crits damage_numbers 0
execute on attacker if entity @s[tag=damage_numbers.falling] run scoreboard players add #crits damage_numbers 1
execute if entity @s[tag=damage_numbers.crit] run scoreboard players add #crits damage_numbers 1
tag @s remove damage_numbers.crit

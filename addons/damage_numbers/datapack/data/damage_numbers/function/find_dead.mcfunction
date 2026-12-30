# Go through all known IDs: whoever is not alive any more was killed or is gone
scoreboard players set #clean damage_numbers 0
scoreboard players operation @e[type=!#damage_numbers:not_alive] damage_numbers.alive = #now damage_numbers
data modify storage damage_numbers: todo set from storage damage_numbers: mobs
execute if data storage damage_numbers: todo[-1].id run function damage_numbers:next with storage damage_numbers: todo[-1]

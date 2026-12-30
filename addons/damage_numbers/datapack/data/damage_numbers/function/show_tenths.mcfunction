# Round, but never down to 0
scoreboard players add #amount damage_numbers 5
scoreboard players operation #amount damage_numbers /= #10 damage_numbers
execute if score #amount damage_numbers matches ..0 run scoreboard players set #amount damage_numbers 1
function damage_numbers:number

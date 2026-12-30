scoreboard players operation #digit damage_numbers = #rest damage_numbers
scoreboard players operation #digit damage_numbers %= #10 damage_numbers
scoreboard players operation #rest damage_numbers /= #10 damage_numbers
return run scoreboard players get #digit damage_numbers

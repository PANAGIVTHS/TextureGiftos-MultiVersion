# Runs as the target: the crit level of this hit. An addon that sets the score decides alone;
# without it, Minecraft's own crit from hitting while falling is level 1.
scoreboard players set #crits damage_numbers 0
execute unless score @s damage_numbers.crits matches 0.. on attacker if entity @s[tag=damage_numbers.falling] run scoreboard players set #crits damage_numbers 1
execute if score @s damage_numbers.crits matches 0.. run scoreboard players operation #crits damage_numbers = @s damage_numbers.crits
scoreboard players reset @s damage_numbers.crits

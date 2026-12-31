# For other datapacks: execute as <mob> at @s run function damage_numbers:show {amount:123}
# Its color always shows how high the number is
scoreboard players set #crits damage_numbers -1
$scoreboard players set #amount damage_numbers $(amount)
function damage_numbers:number

# Crit chance that hitting while falling adds, for all weapons: /function runes:jump_crit {chance:100}
$scoreboard players set #value runes $(chance)
execute store result storage runes: changed_jump int 10 run scoreboard players get #value runes
function runes:admin/apply
$tellraw @s "Hitting while falling now adds $(chance)% crit chance."

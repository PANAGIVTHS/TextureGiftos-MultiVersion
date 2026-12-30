# Runs every tick as each mob with this effect; damages it once per second
$scoreboard players remove @s runes.$(name) 1
$scoreboard players operation #part runes = @s runes.$(name)
scoreboard players operation #part runes %= #20 runes
execute unless score #part runes matches 0 run return 0
$execute store result storage runes: hit.amount double 0.01 run scoreboard players get @s runes.$(name)_damage
$data modify storage runes: hit.name set value "$(name)"
scoreboard players operation #owner runes = @s runes.owner
execute as @a if score @s runes.id = #owner runes run tag @s add runes.me
function runes:effect/hurt with storage runes: hit
tag @a remove runes.me

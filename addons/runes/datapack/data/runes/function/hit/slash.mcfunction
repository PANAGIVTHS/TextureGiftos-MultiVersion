# Tenryū's Hollow Crescent asks how hard it hits this mob: like a normal hit with these runes
execute as @a[tag=tenryu.owner,limit=1] run function runes:hit/slash_owner
function runes:hit/roll
scoreboard players operation #power tenryu.power = #hit runes
execute if score #level runes matches 1.. run scoreboard players operation @s damage_numbers.crits += #level runes
function runes:effect/roll
function runes:hit/time
tag @a remove runes.me

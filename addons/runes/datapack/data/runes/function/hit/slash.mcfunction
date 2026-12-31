# Tenryū's Hollow Crescent asks how hard it hits this mob: like a normal hit with these runes
execute as @a[tag=tenryu.owner,limit=1] run function runes:hit/slash_owner
function runes:hit/roll
scoreboard players operation #power tenryu.power = #hit runes
execute if score #crit runes matches 1 run scoreboard players add @s damage_numbers.crits 1
function runes:effect/roll
function runes:hit/time
tag @a remove runes.me

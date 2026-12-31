# Tenryū's Hollow Crescent asks how hard it hits this mob: like a normal hit with these runes
execute as @a[tag=tenryu.owner,limit=1] run function runes:hit/slash_owner
function runes:hit/roll
scoreboard players operation #power tenryu.power = #hit runes
execute if score #crit runes matches 1 run tag @s add damage_numbers.crit
function runes:effect/roll
function runes:hit/time
tag @a remove runes.me

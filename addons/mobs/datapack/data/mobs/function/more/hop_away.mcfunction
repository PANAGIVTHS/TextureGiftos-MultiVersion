# As a mob, at it: somewhere else around here, if there is room. Macro: {far}
summon marker ~ ~ ~ {Tags:["mobs.there"]}
execute store result storage mobs: top int 1 run data get entity @s Pos[1]
execute store result score #top mobs.x run data get entity @s Pos[1]
scoreboard players add #top mobs.x 4
execute store result storage mobs: there.top int 1 run scoreboard players get #top mobs.x
$data modify storage mobs: there.far set value $(far)
function mobs:more/spread with storage mobs: there
scoreboard players operation #new mobs.id = @s phantom.id
execute as @n[type=marker,tag=mobs.there] at @s if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open unless block ~ ~-0.5 ~ water unless block ~ ~-0.5 ~ lava run function mobs:more/go_there
kill @e[type=marker,tag=mobs.there]

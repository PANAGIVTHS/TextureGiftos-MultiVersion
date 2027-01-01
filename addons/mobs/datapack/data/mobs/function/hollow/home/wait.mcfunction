# Macro: {pos}. It waits inside, and looks at whoever comes back
function mobs:hollow/nowhere
execute if entity @s[tag=mobs.up] run function mobs:hollow/up/drop
kill @e[type=marker,tag=mobs.spot]
$execute positioned $(pos) align xz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["mobs.spot"]}
function mobs:hollow/to_the_spot
kill @e[type=marker,tag=mobs.spot]
tag @s add mobs.at_home
tag @s add mobs.arrived
tag @s add mobs.posing
scoreboard players set @s mobs.wait 1800
execute at @s run function mobs:hollow/gait
function mobs:hollow/pose

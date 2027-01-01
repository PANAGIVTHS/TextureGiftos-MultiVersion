# Macro: {else}. Is there room here?
$execute unless block ~ ~ ~ #mobs:open run return run $(else)
$execute unless block ~ ~2 ~ #mobs:open run return run $(else)
$execute if block ~ ~-1 ~ #mobs:open run return run $(else)
summon marker ~ ~ ~ {Tags:["mobs.spot"]}
function mobs:hollow/to_the_spot
kill @e[type=marker,tag=mobs.spot]
tag @s add mobs.in_yard
scoreboard players set @s mobs.wait 160

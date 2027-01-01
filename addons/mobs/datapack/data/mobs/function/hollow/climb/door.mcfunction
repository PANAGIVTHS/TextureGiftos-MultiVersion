# As the body, in a doorway: it goes through there
kill @e[type=marker,tag=mobs.hole,distance=..12]
execute align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["mobs.hole","mobs.passage"]}
execute at @s run function mobs:hollow/climb/start
function mobs:hollow/anim/squeeze_door/play
tag @s add mobs.locked

# As the body, in such a hole: it goes through there
kill @e[type=marker,tag=mobs.hole,distance=..12]
execute align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["mobs.hole","mobs.passage"]}
execute at @s run function mobs:hollow/climb/start
# It has been through here before? Then it tears it open
execute store result score #again mobs.x run function mobs:hollow/tear/again {times:1}
execute if score #again mobs.x matches 1 run return run function mobs:hollow/tear/play
function mobs:hollow/anim/climb_in/play
tag @s add mobs.locked

# As the body, at it, in front of a window: in there. Fails if that does not work
execute store result score #grief mobs.x run gamerule mob_griefing
execute unless score #grief mobs.x matches 1 run return fail
kill @e[type=marker,tag=mobs.hole,distance=..12]
execute as @n[type=marker,tag=mobs.pane,distance=..5] at @s if block ~ ~ ~ #mobs:window align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["mobs.hole"]}
execute unless entity @e[type=marker,tag=mobs.hole,distance=..6] run return fail
function mobs:hollow/climb/start
# It has been through here before? Then it tears it open
execute store result score #again mobs.x run function mobs:hollow/tear/again {times:1}
execute if score #again mobs.x matches 1 run return run function mobs:hollow/tear/play
function mobs:hollow/anim/climb_in/play
tag @s add mobs.locked
return 1

# Every second, while it stalks or hunts: does whoever it follows hide from it, up on a pillar or down in the ground?
# mobs.hides counts the seconds of that, and goes down again when they come out
scoreboard players set #hide mobs.x 0
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..64] at @s run function mobs:hollow/hide/how
# It has to have seen them go down: this is where they were last, out in the open and not far from it
execute if score #hide mobs.x matches 3 run kill @e[type=marker,tag=mobs.went]
execute if score #hide mobs.x matches 3 at @p[gamemode=!creative,gamemode=!spectator,distance=..40] run summon marker ~ ~ ~ {Tags:["mobs.went"]}
# What it hears: where they are now. Whoever sneaks is not heard
execute if score #hide mobs.x matches 2 if entity @p[gamemode=!creative,gamemode=!spectator,distance=..64,predicate=!mobs:sneaks] run function mobs:hollow/hide/heard
execute if score #hide mobs.x matches 1..2 run scoreboard players add @s mobs.hides 1
execute unless score #hide mobs.x matches 1..2 if score @s mobs.hides matches 1.. run scoreboard players remove @s mobs.hides 3
execute unless score @s mobs.hides matches 1.. run tag @s remove mobs.teased
tag @s remove mobs.wants_up
tag @s remove mobs.wants_down
tag @s remove mobs.teases
execute if score @s mobs.cools matches 1.. run return run scoreboard players remove @s mobs.cools 1
execute unless score @s mobs.hides matches $HOLLOW_PATIENCE.. run return 0
# First it only lets them know that it knows
execute if entity @s[tag=mobs.stalking,tag=!mobs.angry,tag=!mobs.teased] run tag @s add mobs.teases
execute if entity @s[tag=mobs.teases] run tag @s add mobs.restless
execute if entity @s[tag=!mobs.angry] run return 0
execute if score #hide mobs.x matches 1 run tag @s add mobs.wants_up
execute if score #hide mobs.x matches 2 store result score #grief mobs.x run gamerule mob_griefing
execute if score #hide mobs.x matches 2 if score #grief mobs.x matches 1 run tag @s add mobs.wants_down

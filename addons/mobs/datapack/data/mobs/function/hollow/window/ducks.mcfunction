# They have been looking at its face in the window for two seconds. It is gone, and runs: that can be seen
scoreboard players set @s mobs.rest 0
scoreboard players set @s mobs.near 14
scoreboard players set @s mobs.slips 50
tag @s add mobs.noticed
function mobs:hollow/thaw
tag @s remove mobs.still
# Up on the wall it lets go
execute if entity @s[tag=mobs.up] run return run tag @s add mobs.restless
function mobs:hollow/anim/duck/play
tag @s add mobs.locked

# They saw it. It goes back behind the wall, without hurry
tag @s add mobs.slipped
tag @s add mobs.noticed
scoreboard players set @s mobs.rest 0
execute if entity @s[tag=mobs.on_left] run return run function mobs:hollow/anim/corner_back_l/play
function mobs:hollow/anim/corner_back_r/play

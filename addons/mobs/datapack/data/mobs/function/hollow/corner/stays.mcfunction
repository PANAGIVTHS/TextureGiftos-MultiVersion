# All the way out. From now on it goes back when somebody looks
tag @s add mobs.leans
execute if entity @s[tag=mobs.on_left] run return run function mobs:hollow/anim/corner_l/play
function mobs:hollow/anim/corner_r/play

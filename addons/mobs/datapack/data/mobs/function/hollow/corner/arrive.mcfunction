# It stands behind the wall. Now it leans out, slowly
function mobs:hollow/corner/hold
tag @s remove mobs.slipped
tag @s remove mobs.leans
execute store result score @s mobs.wait run random value 160..320
execute if entity @s[tag=mobs.on_left] run return run function mobs:hollow/anim/corner_out_l/play
function mobs:hollow/anim/corner_out_r/play

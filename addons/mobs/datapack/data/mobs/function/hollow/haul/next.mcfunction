# At the foot of the next wall, mobs.left blocks high
scoreboard players set @s mobs.beat 0
execute if score @s mobs.left matches ..0 run return run function mobs:hollow/haul/up_there
execute if score @s mobs.left matches 1 run scoreboard players set @s mobs.haul 4
execute if score @s mobs.left matches 1 run return run function mobs:hollow/anim/step_up/play
execute if score @s mobs.left matches 2 run scoreboard players set @s mobs.haul 3
execute if score @s mobs.left matches 2 run return run function mobs:hollow/anim/mantle/play
scoreboard players set @s mobs.haul 2
function mobs:hollow/anim/climb_up/play
tag @s add mobs.locked

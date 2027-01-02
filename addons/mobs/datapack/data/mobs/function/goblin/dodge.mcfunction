# A roll, or a quick step to one side. Now and then it is too slow
execute store result score @s mobs.rest run random value 40..60
execute store result score #way mobs.x run random value 0..7
execute if score #way mobs.x matches 0 run return run scoreboard players set @s mobs.rest 15
execute if score #way mobs.x matches 1..3 run return run function mobs:goblin/anim/roll/play
execute if score #way mobs.x matches 4..5 run return run function mobs:goblin/anim/step_r/play
function mobs:goblin/anim/step_l/play

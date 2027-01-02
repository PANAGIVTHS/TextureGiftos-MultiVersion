# Nobody noticed: closer next time. It was right behind them: far away again
execute if entity @s[tag=!mobs.noticed] run scoreboard players remove @s mobs.near 4
execute if entity @s[tag=mobs.looming] run scoreboard players set @s mobs.near 18
# Nobody saw it at the window. Sometimes it comes in
execute if entity @s[tag=mobs.at_window,tag=!mobs.noticed] if predicate {condition:"random_chance",type:"random_chance",chance:0.3} if function mobs:hollow/climb/window run return 1
execute if entity @s[tag=mobs.up] run function mobs:hollow/up/drop
tag @s remove mobs.from_corner
execute if entity @s[tag=mobs.at_corner] run tag @s add mobs.from_corner
function mobs:hollow/nowhere
execute if entity @s[tag=mobs.from_corner] run return run tag @s remove mobs.busy
execute if score @s mobs.slips matches 1.. run return run tag @s remove mobs.busy
function mobs:hollow/pose

# Nobody noticed: closer next time. It was right behind them: far away again
execute if entity @s[tag=!mobs.noticed] run scoreboard players remove @s mobs.near 4
execute if entity @s[tag=mobs.looming] run scoreboard players set @s mobs.near 18
execute if entity @s[tag=mobs.at_door] if predicate {condition:"random_chance",type:"random_chance",chance:0.5} run function mobs:hollow/door_opens
execute if entity @s[tag=mobs.up] run function mobs:hollow/up/drop
function mobs:hollow/nowhere
function mobs:hollow/pose
# The door is open: it stays there for a while
execute if entity @s[tag=mobs.in_yard] run tag @s add mobs.posing

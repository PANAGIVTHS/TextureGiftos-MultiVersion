# Nobody noticed: closer next time. It was right behind them: far away again
execute if entity @s[tag=!mobs.noticed] run scoreboard players remove @s mobs.near 4
execute if entity @s[tag=mobs.looming] run scoreboard players set @s mobs.near 18
function mobs:hollow/nowhere
function mobs:hollow/pose

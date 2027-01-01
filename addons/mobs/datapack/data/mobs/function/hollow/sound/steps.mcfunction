# As somebody it follows, at them: steps behind them, in time with theirs, and one more after they stop
scoreboard players operation #walk mobs.x = @s mobs.walk
scoreboard players operation #walk mobs.x += @s mobs.sprint
scoreboard players set @s mobs.walk 0
scoreboard players set @s mobs.sprint 0
execute if score #walk mobs.x matches 60.. run scoreboard players set @s mobs.echo 3
execute unless score @s mobs.echo matches 1.. run return 0
execute if score #walk mobs.x matches ..59 run scoreboard players remove @s mobs.echo 1
execute rotated ~ 0 positioned ^-0.6 ^ ^-5 run playsound minecraft:block.grass.step hostile @s ~ ~ ~ 1 0.6
execute rotated ~ 0 positioned ^-0.6 ^ ^-5 run playsound minecraft:block.roots.step hostile @s ~ ~ ~ 0.7 0.6

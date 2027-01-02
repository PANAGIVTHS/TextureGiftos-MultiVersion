# Macro: {id}. Killed, or only gone because everybody had left?
scoreboard players set @s mobs.state 2
$execute if score left_$(id) mobs.site matches 1 run scoreboard players set @s mobs.state 0
$scoreboard players reset left_$(id) mobs.site
execute if score @s mobs.state matches 2 run function mobs:site/returns

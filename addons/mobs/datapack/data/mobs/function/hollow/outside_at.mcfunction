scoreboard players set #fall mobs.x 0
function mobs:hollow/floor {most:6}
$tag @e[type=marker,tag=mobs.spot,tag=!mobs.by_window,tag=!mobs.by_door] add mobs.$(what)
execute as @e[type=marker,tag=mobs.spot] unless score @s mobs.x = @s mobs.x run scoreboard players operation @s mobs.x = #fall mobs.x

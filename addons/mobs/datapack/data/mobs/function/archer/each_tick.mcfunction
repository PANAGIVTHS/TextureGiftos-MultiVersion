execute if entity @s[tag=mobs.aiming] run scoreboard players remove @s mobs.state 1
execute if entity @s[tag=mobs.aiming] if score @s mobs.state matches ..0 run function mobs:archer/lower

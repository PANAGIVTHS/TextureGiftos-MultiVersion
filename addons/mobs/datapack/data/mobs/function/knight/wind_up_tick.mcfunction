scoreboard players remove @s mobs.state 1
execute if score @s mobs.state matches 0 run function mobs:knight/blow

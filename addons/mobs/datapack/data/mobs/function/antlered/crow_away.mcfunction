# It has enough, and flies off
tp @s ^ ^0.3 ^0.4
scoreboard players add @s mobs.state 1
execute if score @s mobs.state matches 140.. run kill @s

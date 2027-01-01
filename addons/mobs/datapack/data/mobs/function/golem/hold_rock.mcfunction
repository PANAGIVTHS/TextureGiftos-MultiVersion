# As the rock in its hands, at it: goes up with them. Nobody holds it any more: it falls apart
scoreboard players add @s mobs.time 1
execute if score @s mobs.time matches ..12 run tp @s ~ ~0.27 ~
execute if score @s mobs.time matches 22.. run kill @s

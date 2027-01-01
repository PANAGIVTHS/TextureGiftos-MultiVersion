# What glitters goes into her nest
execute as @n[type=item,distance=..3.5] if items entity @s contents #mobs:shiny run function mobs:harpy/take
scoreboard players add @s mobs.state 1

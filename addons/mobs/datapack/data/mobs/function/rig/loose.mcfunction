# As a part of a model, once a second. Parts ride on their mob, and when it dies they lie there for less than 5 seconds.
# One that is alone for longer was forgotten
scoreboard players set #rides mobs.x 0
execute on vehicle run scoreboard players set #rides mobs.x 1
execute if score #rides mobs.x matches 1 run return run scoreboard players reset @s mobs.rest
scoreboard players add @s mobs.rest 1
execute if score @s mobs.rest matches 8.. run kill @s

# Somebody has been looking at it for more than half a second. What does it do? Mostly everything goes dark, and it is gone
tag @s add mobs.decided
execute if entity @s[tag=mobs.up] run return 0
execute if entity @s[tag=mobs.looming] if predicate {condition:"random_chance",type:"random_chance",chance:0.6} run return run function mobs:hollow/blink
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..4] run return 0
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.7} run return run function mobs:hollow/blink
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..9] run return 0
execute if score @s mobs.low matches 1.. run return 0
execute if entity @s[tag=!mobs.at_window] if predicate {condition:"random_chance",type:"random_chance",chance:0.6} run function mobs:hollow/anim/grin/play

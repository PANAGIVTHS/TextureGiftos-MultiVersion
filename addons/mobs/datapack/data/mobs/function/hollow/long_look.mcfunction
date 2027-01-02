# Somebody has been looking at it for more than half a second. What does it do? Mostly everything goes dark, and it is gone
tag @s add mobs.decided
execute if entity @s[tag=mobs.up] run return 0
# From high up or from far below they can keep their eyes on it for long. It does not get out of that so often
execute positioned ~-64 ~-3.5 ~-64 unless entity @a[gamemode=!creative,gamemode=!spectator,dx=127,dy=6,dz=127] if predicate {condition:"random_chance",type:"random_chance",chance:0.6} run return 0
execute if entity @s[tag=mobs.looming] if predicate {condition:"random_chance",type:"random_chance",chance:0.6} run return run function mobs:hollow/blink
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..4] run return 0
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.7} run return run function mobs:hollow/blink
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..9] run return 0
execute if score @s mobs.low matches 1.. run return 0
execute if entity @s[tag=!mobs.at_window] if predicate {condition:"random_chance",type:"random_chance",chance:0.6} run function mobs:hollow/anim/grin/play

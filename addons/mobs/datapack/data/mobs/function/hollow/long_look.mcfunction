# Somebody has been looking at it for more than a second. What does it do?
execute if entity @s[tag=mobs.at_window,tag=!mobs.climbs] if score @s mobs.glance matches 2.. if predicate {condition:"random_chance",type:"random_chance",chance:0.6} run return run function mobs:hollow/window/slam
execute if entity @s[tag=mobs.up] run return 0
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..9] run return 0
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.4} run return run function mobs:hollow/blink
execute if score @s mobs.low matches 1.. run return 0
execute if entity @s[tag=!mobs.at_window] if predicate {condition:"random_chance",type:"random_chance",chance:0.6} run function mobs:hollow/anim/grin/play

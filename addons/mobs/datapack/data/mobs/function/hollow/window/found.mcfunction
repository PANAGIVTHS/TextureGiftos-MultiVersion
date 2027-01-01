# At a pane of glass. One side in a room, and the other outside? One place for each window, not for each pane
execute align xyz positioned ~0.5 ~ ~0.5 if entity @e[type=marker,tag=mobs.pane,distance=..1.6] run return 0
execute align xyz positioned ~0.5 ~ ~0.5 if block ~1 ~ ~ #mobs:open if block ~-1 ~ ~ #mobs:open run return run function mobs:hollow/window/side {x:1,z:0}
execute align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~1 #mobs:open if block ~ ~ ~-1 #mobs:open run function mobs:hollow/window/side {x:0,z:1}

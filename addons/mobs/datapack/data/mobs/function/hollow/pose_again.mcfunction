# What it did is over (it hit the glass, or it grinned). It stands there again like before
execute if entity @s[tag=mobs.up,tag=mobs.climbs] run return run function mobs:hollow/anim/cling/play
execute if entity @s[tag=mobs.at_corner,tag=mobs.slipped] run return run function mobs:hollow/corner/gone
execute if entity @s[tag=mobs.at_corner] run return run function mobs:hollow/corner/stays
execute if entity @s[tag=mobs.up] run return run function mobs:hollow/anim/hang/play
execute if entity @s[tag=mobs.low] run return run function mobs:hollow/pose
execute if entity @s[tag=mobs.at_window,tag=mobs.high] run return run function mobs:hollow/anim/peer_high/play
execute if entity @s[tag=mobs.at_window] run return run function mobs:hollow/anim/peer/play
function mobs:hollow/pose

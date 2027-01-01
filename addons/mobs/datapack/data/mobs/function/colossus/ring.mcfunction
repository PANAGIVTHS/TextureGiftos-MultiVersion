# As the middle of the wave, at it
scoreboard players add @s mobs.time 1
execute if score @s mobs.time matches 23.. run return run kill @s
execute store result storage mobs: ring.far double 0.5 run scoreboard players get @s mobs.time
execute store result storage mobs: ring.from double 0.5 run scoreboard players remove @s mobs.time 1
scoreboard players add @s mobs.time 1
function mobs:colossus/ring_at with storage mobs: ring

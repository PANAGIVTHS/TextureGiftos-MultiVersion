# As an arrow, at it: 2 blocks each tick, in three steps so that it goes through nothing
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
function mobs:dusk/fly_on
execute at @s if entity @s[tag=mobs.dusk_arrow] run function mobs:dusk/fly_on
execute at @s if entity @s[tag=mobs.dusk_arrow] run function mobs:dusk/fly_on
execute at @s if entity @s[tag=mobs.dusk_arrow] positioned ^ ^ ^-2.5 run particle minecraft:dust{color:[0.7,0.35,1.0],scale:0.6} ~ ~ ~ 0.03 0.03 0.03 0 1

# mobs.haul: 1 = to the foot of the wall, 2 = hand over hand, 3 = over the edge, 4 = one step, 5 = somebody stands up there, 6 = digs, 7 = sinks in, 8 = its face in the ceiling
execute unless entity @e[type=marker,tag=mobs.hole,distance=..8] run return run function mobs:hollow/haul/over
execute if score #hurt mobs.hurt matches 9 run scoreboard players add @s mobs.knocks 1
execute if score @s mobs.knocks matches 3.. if score @s mobs.haul matches 2..5 run return run function mobs:hollow/haul/knocked_off
scoreboard players add @s mobs.beat 1
execute if score #beat20 mobs.time matches 0 run function mobs:hollow/hide/second
execute if score @s mobs.beat matches 200.. run return run function mobs:hollow/haul/over
execute if score @s mobs.haul matches 1 run function mobs:hollow/haul/to_foot
execute if score @s mobs.haul matches 2 run function mobs:hollow/haul/climbs
execute if score @s mobs.haul matches 3 run function mobs:hollow/haul/mantles
execute if score @s mobs.haul matches 4 run function mobs:hollow/haul/steps
execute if score @s mobs.haul matches 5 if score @s mobs.beat matches 20..25 as @n[type=marker,tag=mobs.hole] at @s run tp @s ~ ~0.25 ~
execute if score @s mobs.haul matches 7 run function mobs:hollow/haul/sinks_in
execute unless entity @s[tag=mobs.hauls] run return 0
function mobs:hollow/climb/pin
execute rotated as @n[type=marker,tag=mobs.hole] on passengers run rotate @s ~ 0

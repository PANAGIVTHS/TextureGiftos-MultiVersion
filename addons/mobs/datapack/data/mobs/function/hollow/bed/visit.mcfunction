kill @e[type=marker,tag=mobs.spot]
execute as @p[tag=mobs.asleep] at @s run function mobs:hollow/bed/find
execute unless entity @e[type=marker,tag=mobs.spot] run return 0
scoreboard players set @s mobs.slept 6000
function mobs:hollow/nowhere
execute if entity @s[tag=mobs.up] run function mobs:hollow/up/drop
function mobs:hollow/to_the_spot
kill @e[type=marker,tag=mobs.spot]
tag @s add mobs.at_bed
tag @s add mobs.arrived
tag @s add mobs.posing
tag @s add mobs.locked
scoreboard players set @s mobs.wait 400
scoreboard players set @s mobs.dark 50
execute at @s facing entity @p[tag=mobs.asleep] feet run rotate @s ~ 0
execute on passengers at @s facing entity @p[tag=mobs.asleep] feet run rotate @s ~ 0
execute at @s run function mobs:hollow/gait
function mobs:hollow/anim/bedside/play

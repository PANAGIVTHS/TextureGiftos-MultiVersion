# A block in twelve ticks
execute as @n[type=marker,tag=mobs.hole] at @s run tp @s ~ ~0.0833333 ~
execute unless score @s mobs.beat matches 12.. run return 0
scoreboard players set @s mobs.beat 0
scoreboard players remove @s mobs.left 1
execute as @n[type=marker,tag=mobs.hole] at @s positioned ~ ~0.3 ~ align y run tp @s ~ ~ ~
# What is in its way above
execute at @n[type=marker,tag=mobs.hole] unless block ~ ~3 ~ #mobs:open run function mobs:hollow/haul/blocked
execute unless entity @s[tag=mobs.hauls] run return 0
# They went on building, or they jumped down
execute if entity @s[tag=mobs.to_top] run function mobs:hollow/haul/how_far
execute if entity @s[tag=mobs.to_top] if score @s mobs.left matches ..4 run scoreboard players set @s mobs.haul 5
execute if score @s mobs.haul matches 5 run return run function mobs:hollow/anim/over_the_edge/play
execute unless score @s mobs.left matches ..2 run return 0
scoreboard players set @s mobs.haul 3
function mobs:hollow/anim/mantle_up/play

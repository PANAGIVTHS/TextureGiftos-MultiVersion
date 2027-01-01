# A marker that runs over the ground, and lets something come up every few steps
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
execute rotated as @s run tp @s ^ ^ ^0.55
# Up and down with the land
execute at @s unless block ~ ~ ~ #mobs:open run tp @s ~ ~1 ~
execute at @s if block ~ ~-1 ~ #mobs:open run tp @s ~ ~-1 ~
execute at @s unless block ~ ~ ~ #mobs:open run return run kill @s
execute unless score #beat4 mobs.time matches 0 run return 0
execute at @s if entity @s[tag=mobs.of_blood] run function mobs:wild/root_here {kind:"spike",wait:7}
execute at @s if entity @s[tag=mobs.of_wood] run function mobs:wild/root_here {kind:"thorn",wait:7}

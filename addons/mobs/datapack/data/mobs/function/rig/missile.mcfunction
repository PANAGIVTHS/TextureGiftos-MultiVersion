# As something that flies straight ahead, at it: mobs.time ticks long, and hits for mobs.x
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
tp @s ^ ^ ^0.9
execute at @s run particle minecraft:crit ~ ~ ~ 0 0 0 0 1
execute at @s positioned ~ ~-0.9 ~ as @e[distance=..1.15,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion,limit=1,sort=nearest] run return run function mobs:rig/missile_hit
execute at @s positioned ^ ^ ^0.5 unless block ~ ~ ~ #mobs:open run function mobs:rig/missile_stuck

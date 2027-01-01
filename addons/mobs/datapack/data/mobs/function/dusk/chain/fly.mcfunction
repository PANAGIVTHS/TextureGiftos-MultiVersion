# As the tip of the tendril, at it. It can be dodged, but only just
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
execute positioned ^ ^ ^0.6 unless block ~ ~ ~ #mobs:open run return run kill @s
tp @s ^ ^ ^1.2
particle minecraft:dust{color:[0.45,0.1,0.75],scale:1.5} ~ ~ ~ 0.12 0.12 0.12 0 6 force
particle minecraft:witch ~ ~ ~ 0.15 0.15 0.15 0 3
execute at @s positioned ~ ~-0.9 ~ as @e[distance=..1.3,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion,limit=1,sort=nearest] run return run function mobs:dusk/chain/caught
execute at @s unless block ~ ~ ~ #mobs:open run kill @s

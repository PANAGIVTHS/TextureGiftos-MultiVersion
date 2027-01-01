tp @s ^ ^ ^0.67
execute positioned ^ ^ ^0.67 positioned ~ ~-0.9 ~ as @e[distance=..1.1,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion,limit=1,sort=nearest] run return run function mobs:dusk/arrow_hit
execute positioned ^ ^ ^1.2 unless block ~ ~ ~ #mobs:open run function mobs:dusk/arrow_stuck

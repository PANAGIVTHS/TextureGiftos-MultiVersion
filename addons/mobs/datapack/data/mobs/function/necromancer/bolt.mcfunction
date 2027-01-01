# As a bolt of soul fire, at it
scoreboard players remove @s mobs.time 1
execute if score @s mobs.time matches ..0 run return run kill @s
execute rotated as @s run tp @s ^ ^ ^0.6
execute at @s run particle minecraft:soul_fire_flame ~ ~ ~ 0.1 0.1 0.1 0.01 5
execute at @s run particle minecraft:sculk_soul ~ ~ ~ 0 0 0 0 1
execute at @s positioned ~ ~-0.9 ~ if entity @e[distance=..1.2,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run return run function mobs:necromancer/bolt_hit
execute at @s unless block ~ ~ ~ #mobs:open run function mobs:necromancer/bolt_hit
